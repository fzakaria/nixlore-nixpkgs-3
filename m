From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1-hdr: 4.3.1 -> 4.3.2
Date: Sat, 02 Jan 2027 08:33:32 +0000
Message-ID: <610487.patch.e0c5630f75a9@nixpkgs.nixlore.dev>
In-Reply-To: <610487@nixpkgs.nixlore.dev>
References: <610487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610487/commits/e0c5630f75a95e747b356c26ad89452d82d3e66f
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-hdr/package.nix | 43 +++++++++++++------------
 1 file changed, 23 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
index 3dddfdac0762..e7812d3c3939 100644
--- a/pkgs/by-name/sv/svt-av1-hdr/package.nix
+++ b/pkgs/by-name/sv/svt-av1-hdr/package.nix
@@ -4,45 +4,43 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  ninja,
   yasm,
-  cpuinfo,
   libdovi,
   hdr10plus,
-  nix-update-script,
+  gitUpdater,
 }:
 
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
@@ -51,12 +49,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libdovi
     hdr10plus
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    cpuinfo
   ];
 
-  passthru.updateScript = nix-update-script { };
+  # CMake LTO check
+  preConfigure = ''
+    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_C_COMPILER_RANLIB=$(command -v $RANLIB)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_AR=$(command -v $AR)"
+    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER_RANLIB=$(command -v $RANLIB)"
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     homepage = "https://github.com/juliobbv-p/svt-av1-hdr";
