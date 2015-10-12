From: "Ryan Scheel (Havvy)" <ryan.havvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: 4.1.2 -> 4.2.1
Date: Mon, 12 Oct 2015 19:37:37 +0000
Message-ID: <10359.patch.b844a0bdf16e@nixpkgs.nixlore.dev>
In-Reply-To: <10359@nixpkgs.nixlore.dev>
References: <10359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10359/commits/b844a0bdf16ef8cb06d32fde6bb9e10ac075b9aa
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 2a4a7244d4d6..14b8e5a8833a 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -2,19 +2,17 @@
 , pkgconfig, runCommand, which, libtool
 }:
 
-# nodejs 0.12 can't be built on armv5tel. Armv6 with FPU, minimum I think.
+# nodejs >= 0.12 can't be built on armv5tel. Armv6 with FPU, minimum I think.
 # Related post: http://zo0ok.com/techfindings/archives/1820
 assert stdenv.system != "armv5tel-linux";
 
 let
-  version = "4.1.2";
+  version = "4.2.1";
 
   deps = {
     inherit openssl zlib libuv;
 
-    # disabled system v8 because v8 3.14 no longer receives security fixes
-    # we fall back to nodejs' internal v8 copy which receives backports for now
-    # inherit v8
+    # disabled system v8 because nodejs's version includes custom backports.
   } // (stdenv.lib.optionalAttrs (!stdenv.isDarwin) {
     inherit http-parser;
   });
@@ -31,7 +29,7 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.gz";
-    sha256 = "0j9ca1fjgljzh4m9l9d8g81510j0ljvaf031qij9psiz79qc7gpy";
+    sha256 = "0qr6cxdgkvk3vdj6q5zf0cnxdhrh0h6736m1rl7kinxlqgsbjqc8";
   };
 
   configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps) ++ [ "--without-dtrace" ];
