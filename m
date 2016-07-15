From: "Tobias Pflug" <tobias.pflug@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: 6.2.2 -> 6.3.0
Date: Fri, 15 Jul 2016 07:27:44 +0000
Message-ID: <16975.patch.70720f7e2628@nixpkgs.nixlore.dev>
In-Reply-To: <16975@nixpkgs.nixlore.dev>
References: <16975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16975/commits/70720f7e26286b5b29a4c2cfac9909472a876782
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 3 ++-
 pkgs/development/web/nodejs/v6.nix     | 7 ++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index cae7648e6e93..38018c28ae0d 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -3,6 +3,7 @@
 , version
 , src
 , preBuild ? ""
+, extraConfigFlags ? []
 , ...
 }:
 
@@ -30,7 +31,7 @@ in stdenv.mkDerivation {
 
   name = "nodejs-${version}";
 
-  configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps) ++ [ "--without-dtrace" ];
+  configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps) ++ [ "--without-dtrace" ] ++ [ extraConfigFlags ];
   dontDisableStatic = true;
   prePatch = ''
     patchShebangs .
diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
index bde9065d085a..e2c8846f1ca0 100644
--- a/pkgs/development/web/nodejs/v6.nix
+++ b/pkgs/development/web/nodejs/v6.nix
@@ -4,12 +4,13 @@
 }@args:
 
 import ./nodejs.nix (args // rec {
-  version = "6.2.2";
+  version = "6.3.0";
   src = fetchurl {
     url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
-    sha256 = "2dfeeddba750b52a528b38a1c31e35c1fb40b19cf28fbf430c3c8c7a6517005a";
+    sha256 = "0b7npvxrby203z59r4jnd2v2x54lg8d2gc96c2gj3zyzzrdh3hk6";
   };
-  preBuild = stdenv.lib.optionalString (stdenv.system == "x86_64-darwin") ''
+  extraConfigFlags = stdenv.lib.optionalString (stdenv.isDarwin) [ "--without-inspector" ];
+  preBuild = stdenv.lib.optionalString (stdenv.isDarwin) ''
     sed -i -e "s|tr1/type_traits|type_traits|g" \
       -e "s|std::tr1|std|" src/util.h
   '';
