From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1-hdr: 4.3.1 -> 4.3.2
Date: Sat, 02 Jan 2027 08:33:32 +0000
Message-ID: <610487.patch.1abbdc7f8d2d@nixpkgs.nixlore.dev>
In-Reply-To: <610487@nixpkgs.nixlore.dev>
References: <610487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610487/commits/1abbdc7f8d2dc9223a6c72886388117fa557ecd4
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-hdr/package.nix | 39 +++++++++++++------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
index 3dddfdac0762..06ae554a6ef6 100644
--- a/pkgs/by-name/sv/svt-av1-hdr/package.nix
+++ b/pkgs/by-name/sv/svt-av1-hdr/package.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  ninja,
   yasm,
-  cpuinfo,
   libdovi,
   hdr10plus,
   nix-update-script,
@@ -13,36 +13,34 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1-hdr";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "juliobbv-p";
     repo = "svt-av1-hdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GmTXVO6otyhUtpvlwwWn4eWWwcvS7ba86vn+AN0qovk=";
+    hash = "sha256-0lGlUFHb8k1KAr8V9jIipn6m63o5x5DSoa2CmCTfEYo=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
   cmakeBuildType = "Release";
 
-  cmakeFlags =
-    lib.mapAttrsToList
-      (
-        n: v:
-        lib.cmakeOptionType (builtins.typeOf v) n (
-          if builtins.isBool v then lib.boolToString v else toString v
-        )
-      )
-      {
-        LIBDOVI_FOUND = true;
-        LIBHDR10PLUS_RS_FOUND = true;
-      };
+  cmakeFlags = [
+    (lib.cmakeBool "LIBDOVI_FOUND" true)
+    (lib.cmakeBool "LIBHDR10PLUS_RS_FOUND" true)
+  ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    ninja
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [
     yasm
@@ -51,11 +49,16 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libdovi
     hdr10plus
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    cpuinfo
   ];
 
+  # CMake LTO check
+  preConfigure = ''
+    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_RANLIB=$(command -v $RANLIB)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_RANLIB=$(command -v $RANLIB)"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
