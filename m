From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Mon, 08 Apr 2019 08:29:14 +0000
Message-ID: <59105.c480736202@nixpkgs.nixlore.dev>
In-Reply-To: <59105@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#issuecomment-480736202
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thing I did to unpack the patch:

```diff
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 1dacfe87486..ed557c12fd9 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -1,4 +1,4 @@
-{ fetchpatch, fetchurl }:
+{ stdenv, fetchpatch, fetchurl }:
 
 rec {
   bridge_stp_helper =
@@ -89,13 +89,22 @@ rec {
     { fn = "0016-Add-ck1-version.patch";                                      h = "1k1dd3bxm3vf6afzbgw64ddmsng0w4w9l0yg6kb3fz82l22cwpc8"; }
   ];
 
-  ck_4_19 = rec {
-    name = "patch-4.19-ck1";
-    patch = fetchurl {
-      inherit name;
-      url    = http://ck.kolivas.org/patches/4.0/4.19/4.19-ck1/patch-4.19-ck1.xz;
-      sha256 = "77863d16a08e1b3c726b6c965f1bb7c672bd7317776810121062b73f9ea26780";
+  ck_4_19 = let
+    unpackedPatch = stdenv.mkDerivation rec {
+      name = "4.19-ck1";
+
+      src = fetchurl {
+        url    = http://ck.kolivas.org/patches/4.0/4.19/4.19-ck1/patch-4.19-ck1.xz;
+        sha256 = "77863d16a08e1b3c726b6c965f1bb7c672bd7317776810121062b73f9ea26780";
+      };
+
+      unpackPhase = "true";
+      installPhase = ''
+        unxz -c $src > $out
+      '';
     };
+  in rec {
+    patch = unpackedPatch;
   };
 
   ck_5_0 = rec {

```

Maybe do something in `postFetch` for `fetchurl` instead of that. 

Or perhaps we can just get a compare patch from github
* https://github.com/ckolivas/linux/compare/84df9525b0c27f3ebc2ebb1864fa62a97fdedb7d..da178919d63ecfec2738877abae02cd2ce8aa29c.patch
