From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] temporal_capi: fix installCheckPhase for cross and static builds
Date: Fri, 25 Dec 2026 15:55:01 +0000
Message-ID: <607269.patch.c57cc236c976@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/c57cc236c97620e89018fde812f47e92036cabbb
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225155501.GByqc2G5fRbf9xizepvwuIfT6GA-5x7C7L4fEKS4f1g@z>

`installCheckPhase` invoked bare `pkg-config`, `cc`, and `c++` and passed
the combined `--cflags --libs` flags before the source file, which broke
both cross-compilation (where tools are target-prefixed) and static
linking (where `-ltemporal_capi` must follow the source file).

Use `$PKG_CONFIG`, `$CC`, and `$CXX`, split `CFLAGS` and `LIBS` so
`$LIBS` comes after the source file, and guard `doInstallCheck` with
`stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
---
 pkgs/by-name/te/temporal_capi/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/temporal_capi/package.nix b/pkgs/by-name/te/temporal_capi/package.nix
index 9442a6953ac7..fe6edbf39318 100644
--- a/pkgs/by-name/te/temporal_capi/package.nix
+++ b/pkgs/by-name/te/temporal_capi/package.nix
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # We don't want to run Rust checks, we only check the resulting lib using C/C++ in the installCheckPhase.
   doCheck = false;
-  doInstallCheck = true;
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   nativeInstallCheckInputs = [
     stdenv.cc
     pkg-config
@@ -85,10 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    FLAGS=$(PKG_CONFIG_PATH="$dev/lib/pkgconfig" pkg-config --cflags --libs temporal_capi)
-    cc $FLAGS temporal_capi/tests/c/simple.c -o c_test
+    CFLAGS=$(PKG_CONFIG_PATH="$dev/lib/pkgconfig" "$PKG_CONFIG" --cflags temporal_capi)
+    LIBS=$(PKG_CONFIG_PATH="$dev/lib/pkgconfig" "$PKG_CONFIG" --libs temporal_capi)
+    "$CC" $CFLAGS temporal_capi/tests/c/simple.c -o c_test $LIBS
     ./c_test
-    c++ $FLAGS temporal_capi/tests/cpp/simple.cpp -o cpp_test
+    "$CXX" $CFLAGS temporal_capi/tests/cpp/simple.cpp -o cpp_test $LIBS
     ./cpp_test
 
     runHook postInstallCheck
