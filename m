From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: disble ghostscript vector formats
Date: Wed, 22 Aug 2018 10:06:17 +0000
Message-ID: <45457.patch.9cc700b385de@nixpkgs.nixlore.dev>
In-Reply-To: <45457@nixpkgs.nixlore.dev>
References: <45457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45457/commits/9cc700b385dec9a664da411256950dcf4d3b54ed
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security hole in ghostscript.
See https://www.kb.cert.org/vuls/id/332928
---
 pkgs/applications/graphics/ImageMagick/7.0.nix      |  6 +++++-
 pkgs/applications/graphics/ImageMagick/default.nix  |  6 +++++-
 .../graphics/ImageMagick/disable_gs_formats.patch   | 13 +++++++++++++
 3 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/graphics/ImageMagick/disable_gs_formats.patch

diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
index 86aafa9697df..0b156c270323 100644
--- a/pkgs/applications/graphics/ImageMagick/7.0.nix
+++ b/pkgs/applications/graphics/ImageMagick/7.0.nix
@@ -31,7 +31,11 @@ stdenv.mkDerivation rec {
     inherit (cfg) sha256;
   };
 
-  patches = [ ./imagetragick.patch ] ++ cfg.patches;
+  patches = [
+    ./imagetragick.patch
+    # work around for ghostscript vulnerability https://www.kb.cert.org/vuls/id/332928
+    ./disable_gs_formats.patch
+  ] ++ cfg.patches;
 
   outputs = [ "out" "dev" "doc" ]; # bin/ isn't really big
   outputMan = "out"; # it's tiny
diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 94a4aeaa9337..51758d2139dc 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -43,7 +43,11 @@ stdenv.mkDerivation rec {
     inherit (cfg) sha256;
   };
 
-  patches = [ ./imagetragick.patch ] ++ cfg.patches;
+  patches = [
+    ./imagetragick.patch
+    # work around for ghostscript vulnerability https://www.kb.cert.org/vuls/id/332928
+    ./disable_gs_formats.patch
+  ] ++ cfg.patches;
 
   outputs = [ "out" "dev" "doc" ]; # bin/ isn't really big
   outputMan = "out"; # it's tiny
diff --git a/pkgs/applications/graphics/ImageMagick/disable_gs_formats.patch b/pkgs/applications/graphics/ImageMagick/disable_gs_formats.patch
new file mode 100644
index 000000000000..6b23757d54d6
--- /dev/null
+++ b/pkgs/applications/graphics/ImageMagick/disable_gs_formats.patch
@@ -0,0 +1,13 @@
+diff --git a/config/policy.xml b/config/policy.xml
+index d497934..a763016 100644
+--- a/config/policy.xml
++++ b/config/policy.xml
+@@ -77,4 +77,8 @@
+   <!-- <policy domain="cache" name="memory-map" value="anonymous"/> -->
+   <!-- <policy domain="cache" name="synchronize" value="True"/> -->
+   <!-- <policy domain="cache" name="shared-secret" value="passphrase" stealth="true"/> -->
++  <policy domain="coder" rights="none" pattern="PS" />
++  <policy domain="coder" rights="none" pattern="EPS" />
++  <policy domain="coder" rights="none" pattern="PDF" />
++  <policy domain="coder" rights="none" pattern="XPS" />
+ </policymap>
