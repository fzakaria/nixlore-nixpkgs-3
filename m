From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] java: More default cleanups
Date: Fri, 02 Jan 2015 08:28:09 +0000
Message-ID: <5526.patch.a02992cba41b@nixpkgs.nixlore.dev>
In-Reply-To: <5526@nixpkgs.nixlore.dev>
References: <5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5526/commits/a02992cba41b1751c6dd2d25d1735b598428b97f
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/solr.nix          | 2 +-
 nixos/modules/services/web-servers/winstone.nix | 2 +-
 pkgs/tools/graphics/zxing/default.nix           | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/search/solr.nix b/nixos/modules/services/search/solr.nix
index bc5cbe83cff6..7886d1e2e8e6 100644
--- a/nixos/modules/services/search/solr.nix
+++ b/nixos/modules/services/search/solr.nix
@@ -44,7 +44,7 @@ in {
 
       javaPackage = mkOption {
         type = types.package;
-        default = pkgs.openjre;
+        default = pkgs.jre;
         description = ''
           Which Java derivation to use for running solr.
         '';
diff --git a/nixos/modules/services/web-servers/winstone.nix b/nixos/modules/services/web-servers/winstone.nix
index 7f48012f158e..eed16a64f2a8 100644
--- a/nixos/modules/services/web-servers/winstone.nix
+++ b/nixos/modules/services/web-servers/winstone.nix
@@ -30,7 +30,7 @@ let
 
       javaPackage = mkOption {
         type = types.package;
-        default = pkgs.openjre;
+        default = pkgs.jre;
         description = ''
           Which Java derivation to use for running Winstone.
         '';
diff --git a/pkgs/tools/graphics/zxing/default.nix b/pkgs/tools/graphics/zxing/default.nix
index 6834150f4775..df85b4473bb7 100644
--- a/pkgs/tools/graphics/zxing/default.nix
+++ b/pkgs/tools/graphics/zxing/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, openjre, jre ? openjre}:
+{ stdenv, fetchurl, jre }:
 stdenv.mkDerivation rec {
   name = "zxing-${version}";
   version = "3.1.0";
