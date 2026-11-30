<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes" doctype-system="about:legacy-compat"/>
    <xsl:strip-space elements="*"/>

    <xsl:key name="by-city" match="item" use="@city"/>
    <xsl:key name="by-company" match="item" use="concat(@city, '|', @org)"/>

    <xsl:template match="/orgs">
        <html>
            <head>
                <title>Города</title>
            </head>
            <body>
                <h1>Города и компании</h1>
                <ul>
                    <xsl:for-each select="item[generate-id() = generate-id(key('by-city', @city)[1])]">
                        <li>
                            <h3><xsl:value-of select="@city"/></h3>
                            <p>Всего товаров: <xsl:value-of select="count(key('by-city', @city))"/></p>
                            <xsl:for-each select="key('by-city', @city)[generate-id() = generate-id(key('by-company', concat(@city, '|', @org))[1])]">
                                <xsl:variable name="products" select="key('by-company', concat(@city, '|', @org))"/>
                                <ul>
                                    <li>
                                        <h4><xsl:value-of select="@org"/></h4>
                                        <p>Всего товаров: <xsl:value-of select="count($products)"/></p>
                                        <ul>
                                            <xsl:for-each select="$products">
                                                <xsl:sort select="@title" data-type="text" order="ascending" lang="ru"/>
                                                <li><xsl:value-of select="@title"/></li>
                                            </xsl:for-each>
                                        </ul>
                                    </li>
                                </ul>
                            </xsl:for-each>
                        </li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
