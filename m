From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] androidenv: generate m2repository packages from addon.xml
Date: Sun, 25 Mar 2018 22:42:55 +0000
Message-ID: <37805.patch.055e5d2a5090@nixpkgs.nixlore.dev>
In-Reply-To: <37805@nixpkgs.nixlore.dev>
References: <37805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37805/commits/055e5d2a5090f902dcd0d242937addb89f331a5f
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/addon.xml  |  2 +-
 pkgs/development/mobile/androidenv/addons.nix | 39 +++++++++++++++++++
 .../mobile/androidenv/generate-addons.xsl     | 36 +++++++++++++++++
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/addon.xml b/pkgs/development/mobile/androidenv/addon.xml
index 1bc1d110db16..42a690334cf3 100644
--- a/pkgs/development/mobile/androidenv/addon.xml
+++ b/pkgs/development/mobile/androidenv/addon.xml
@@ -1134,7 +1134,7 @@ THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS &quot;AS IS&
 		<sdk:vendor-display>Google Inc.</sdk:vendor-display>
 		<sdk:name-id>google_apis</sdk:name-id>
 		<sdk:name-display>Google APIs</sdk:name-display>
-		<sdk:api-level>23</sdk:api-level>
+		<sdk:api-level>25</sdk:api-level>
 		<sdk:description>Android + Google APIs</sdk:description>
 		<sdk:libs>
 			<sdk:lib>
diff --git a/pkgs/development/mobile/androidenv/addons.nix b/pkgs/development/mobile/androidenv/addons.nix
index ab5d570a3273..a501a3499500 100644
--- a/pkgs/development/mobile/androidenv/addons.nix
+++ b/pkgs/development/mobile/androidenv/addons.nix
@@ -316,5 +316,44 @@ in
       url = "https://developer.android.com/";
     };
   };
+  android_m2repository = stdenv.mkDerivation rec {
+    version = "47";
+    name = "android_m2repository-${version}";
+    src = fetchurl {
+      url = https://dl.google.com/android/repository/android_m2repository_r47.zip;
+      sha1 = "a0d22beacc106a6977321f2b07d692ce4979e96a";
+    };
+    meta = {
+      description = "Android Support Repository - Local Maven repository for Support Libraries";
+      url = http://developer.android.com/;
+    };
+    buildCommand = ''
+      mkdir -p $out
+      cd $out
+      unzip $src
+    '';
+
+    buildInputs = [ unzip ];
+  };
+  google_m2repository = stdenv.mkDerivation rec {
+    version = "58";
+    name = "google_m2repository-${version}";
+    src = fetchurl {
+      url = https://dl.google.com/android/repository/google_m2repository_gms_v11_3_rc05_wear_2_0_5.zip;
+      sha1 = "05086add9e3a0eb1b67111108d7757a4337c3f10";
+    };
+    meta = {
+      description = "Google Repository - Local Maven repository for Support Libraries";
+      url = http://developer.android.com/;
+    };
+    buildCommand = ''
+      mkdir -p $out
+      cd $out
+      unzip $src
+    '';
+
+    buildInputs = [ unzip ];
+  };
+
 
 }
diff --git a/pkgs/development/mobile/androidenv/generate-addons.xsl b/pkgs/development/mobile/androidenv/generate-addons.xsl
index d32ad717cd79..3ba6687eedc4 100644
--- a/pkgs/development/mobile/androidenv/generate-addons.xsl
+++ b/pkgs/development/mobile/androidenv/generate-addons.xsl
@@ -4,6 +4,22 @@
   xmlns:sdk="http://schemas.android.com/sdk/android/addon/7">
 
   <xsl:output omit-xml-declaration="yes" indent="no" />
+  <xsl:template name="revision">
+    <xsl:param name="separator"/>
+    <xsl:value-of select="sdk:revision/sdk:major"/>
+    <xsl:if test="sdk:revision/sdk:minor &gt; 0 or sdk:revision/sdk:micro &gt; 0">
+      <xsl:value-of select="$separator"/>
+      <xsl:value-of select="sdk:revision/sdk:minor"/>
+      <xsl:if test="sdk:revision/sdk:micro &gt; 0">
+        <xsl:value-of select="$separator"/>
+        <xsl:value-of select="sdk:revision/sdk:micro"/>
+      </xsl:if>
+    </xsl:if>
+    <xsl:if test="sdk:revision/sdk:preview">
+      <xsl:text>-rc</xsl:text>
+      <xsl:value-of select="sdk:revision/sdk:preview"/>
+    </xsl:if>
+  </xsl:template>
   <xsl:template match="/sdk:sdk-addon">
 # This file is generated from generate-addons.sh. DO NOT EDIT.
 # Execute generate-addons.sh or fetch.sh to update the file.
@@ -74,6 +90,26 @@ in
       url = "https://developer.android.com/";
     };
   };
+</xsl:for-each><xsl:for-each select="sdk:extra[sdk:path='m2repository']">
+<xsl:text>  </xsl:text><xsl:value-of select="sdk:vendor-id"/>_m2repository = stdenv.mkDerivation rec {
+    version = "<xsl:call-template name="revision"><xsl:with-param name="separator">.</xsl:with-param></xsl:call-template>";
+    name = "<xsl:value-of select="sdk:vendor-id"/>_m2repository-${version}";
+    src = fetchurl {
+      url = https://dl.google.com/android/repository/<xsl:value-of select="sdk:archives/sdk:archive/sdk:url"/>;
+      sha1 = "<xsl:value-of select="sdk:archives/sdk:archive/sdk:checksum[@type='sha1']" />";
+    };
+    meta = {
+      description = "<xsl:value-of select="sdk:name-display"/> - <xsl:value-of select="sdk:description"/>";
+      url = http://developer.android.com/;
+    };
+    buildCommand = ''
+      mkdir -p $out
+      cd $out
+      unzip $src
+    '';
+
+    buildInputs = [ unzip ];
+  };
 </xsl:for-each>
 
 }
