From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Tue, 23 Jun 2020 23:26:12 +0000
Message-ID: <73795.c648479261@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-648479261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What remains to decide if

1. we want to apply a patch like
```patch
--- a/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
+++ b/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl
@@ -31,6 +31,9 @@
       <!-- versioned system-wide config -->
       <include ignore_missing="yes">/etc/fonts/<xsl:value-of select="$fontconfigConfigVersion" />/conf.d</include>
 
+      <!-- versioned per-user config -->
+      <include ignore_missing="yes" prefix="xdg">fontconfig/nixfc-<xsl:value-of select="$fontconfigConfigVersion" />-fonts.conf</include>
+
       <!-- upstream config -->
       <include><xsl:value-of select="$fontconfig" />/etc/fonts/conf.d</include>
 
```
and have home-manager install its config to `$XDG_CONFIG_HOME/fontconfig/nixfc-2.11-fonts.conf`, or

2. have home-manager set `FONTCONFIG_FILE` environment variable pointing to its config (possibly also have the config include `conf.d`(s) in `/etc`), or

3. do nothing for now and lose home-manager fontconfig support outside of NixOS.

cc @rycee
