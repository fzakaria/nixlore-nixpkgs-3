From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] z3: fix reproducibility
Date: Sun, 11 Jan 2026 05:17:43 +0000
Message-ID: <478929.patch.a9d830a649fb@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/a9d830a649fb088abc733aa0c0f2b1c9e34a6d5b
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent Python from writing timestamp-based bytecode caches into the
python output when importing z3 during postInstallCheck and
pythonImportsCheckPhase.

Remap the transient build directory with -ffile-prefix-map so __FILE__
paths embedded by UNREACHABLE() and NOT_IMPLEMENTED_YET() do not differ
between builds.
---
 pkgs/by-name/z3/z3/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 3449d0db24e1..a8afcef35c90 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  env.PYTHONDONTWRITEBYTECODE = "1";
+
   nativeBuildInputs = [
     python3Packages.python
     cmake
@@ -59,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = lib.optionals ocamlBindings [ zarith ];
   enableParallelBuilding = true;
 
+  preConfigure = ''
+    # UNREACHABLE() and NOT_IMPLEMENTED_YET() embed __FILE__ even in release builds.
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -ffile-prefix-map=$NIX_BUILD_TOP=/build"
+  '';
+
   postPatch = ''
     substituteInPlace z3.pc.cmake.in \
       --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
