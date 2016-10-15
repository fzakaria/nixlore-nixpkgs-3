From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] renoise: use fetchOneOf
Date: Sat, 15 Oct 2016 16:05:28 +0000
Message-ID: <19582.patch.2555a3c8c44d@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582/commits/2555a3c8c44dd7f2c6b50887d13ee5d0c4681a33
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 56 ++++++++++-----------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
index 91e8f1be6ece..2147faa17bb3 100644
--- a/pkgs/applications/audio/renoise/default.nix
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -1,36 +1,36 @@
-{ stdenv, lib, requireFile, demo, fetchurl, libX11, libXext, libXcursor, libXrandr, libjack2, alsaLib, ... }:
-
+{ stdenv, lib, fetchOneOf, demo
+, libX11, libXext, libXcursor, libXrandr, libjack2, alsaLib, ...
+}:
+let
+  demoStr = if demo then "-demo" else "";
+in
 stdenv.mkDerivation rec {
   name = "renoise";
 
   buildInputs = [ libX11 libXext libXcursor libXrandr alsaLib libjack2 ];
 
-  src =
-    if stdenv.system == "x86_64-linux" then
-        if demo then
-        fetchurl {
-            url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86_64.tar.bz2";
-            sha256 = "1q7f94wz2dbz659kpp53a3n1qyndsk0pkb29lxdff4pc3ddqwykg";
-        }
-        else
-        requireFile {
-            url = "http://backstage.renoise.com/frontend/app/index.html#/login";
-            name = "rns_3_0_1_linux_x86_64.tar.gz";
-            sha256 = "1yb5w5jrg9dk9fg5rfvfk6p0rxn4r4i32vxp2l9lzhbs02pv15wd";
-        }
-    else if stdenv.system == "i686-linux" then
-        if demo then
-        fetchurl {
-            url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86.tar.bz2";
-            sha256 = "0dgqvib4xh2yhgh2wajj11wsb6xiiwgfkhyz32g8vnyaij5q8f58";
-        }
-        else
-        requireFile {
-            url = "http://backstage.renoise.com/frontend/app/index.html#/login";
-            name = "rns_3_0_1_reg_x86.tar.gz";
-            sha256 = "1swax2jz0gswdpzz8alwjfd8rhigc2yfspj7p8wvdvylqrf7n8q7";
-        }
-    else throw "platform is not suppored by Renoise";
+  src = fetchOneOf "${stdenv.system}${demoStr}" {
+    "x86_64-linux-demo" = {
+      url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86_64.tar.bz2";
+      sha256 = "1q7f94wz2dbz659kpp53a3n1qyndsk0pkb29lxdff4pc3ddqwykg";
+    };
+    "x86_64-linux" = {
+      fetcher = "requireFile";
+      url = "http://backstage.renoise.com/frontend/app/index.html#/login";
+      name = "rns_3_0_1_linux_x86_64.tar.gz";
+      sha256 = "1yb5w5jrg9dk9fg5rfvfk6p0rxn4r4i32vxp2l9lzhbs02pv15wd";
+    };
+    "i686-linux-demo" = {
+      url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86.tar.bz2";
+      sha256 = "0dgqvib4xh2yhgh2wajj11wsb6xiiwgfkhyz32g8vnyaij5q8f58";
+    };
+    "i686-linux" = {
+      fetcher = "requireFile";
+      url = "http://backstage.renoise.com/frontend/app/index.html#/login";
+      name = "rns_3_0_1_reg_x86.tar.gz";
+      sha256 = "1swax2jz0gswdpzz8alwjfd8rhigc2yfspj7p8wvdvylqrf7n8q7";
+    };
+  };
 
   installPhase = ''
     cp -r Resources $out
