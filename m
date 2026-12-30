From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] julia: move full testsuite to passthru.tests
Date: Wed, 30 Dec 2026 20:43:45 +0000
Message-ID: <609567.patch.87d4c40d15ed@nixpkgs.nixlore.dev>
In-Reply-To: <609567@nixpkgs.nixlore.dev>
References: <609567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609567/commits/87d4c40d15ede2403552be3ee73407280b4a6ac2
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running Julia's full ~70M-test runtests.jl suite during installCheckPhase
adds 2-3+ hours per build on 4-core CI runners and frequently fails on
unrelated flaky tests (e.g. gc.jl forced full sweep checks) or hits CI
timeouts when building multiple versions.

Keep a fast deterministic smoke check in installCheckPhase (now enabled
on all platforms including Darwin) and move the full runtests.jl suite
to passthru.tests.testsuite so it can still be run explicitly via
`julia.tests.testsuite` or `nixpkgs-review --tests`.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/generic.nix | 52 +++++++++++++-------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 1ce1a561f986..f95a475abc0d 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -25,6 +25,7 @@
   unzip,
   ncurses,
   curl,
+  runCommand,
 }:
 
 let
@@ -62,7 +63,7 @@ let
   ];
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "julia";
 
   inherit version patches;
@@ -163,31 +164,48 @@ stdenv.mkDerivation rec {
     codesign -s - --force --entitlements ./contrib/mac/app/Entitlements.plist $out/bin/julia
   '';
 
-  # tests are flaky for aarch64-linux on hydra
-  # some tests not working on aarch64-darwin for unrelated reasons
-  doInstallCheck =
-    stdenv.hostPlatform.isLinux
-    && (lib.versionAtLeast version "1.10" || !stdenv.hostPlatform.isAarch64);
+  doInstallCheck = true;
 
   preInstallCheck = ''
-    export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
-    # Some tests require read/write access to $HOME.
-    # And $HOME cannot be equal to $TMPDIR as it causes test failures
     export HOME=$(mktemp -d)
   '';
 
   installCheckPhase = ''
     runHook preInstallCheck
-    # Command lifted from `test/Makefile`.
-    $out/bin/julia \
-      --check-bounds=yes \
-      --startup-file=no \
-      --depwarn=error \
-      $out/share/julia/test/runtests.jl \
-      --skip internet_required ${toString skip_tests}
+    $out/bin/julia --startup-file=no -e '
+      using Test, LinearAlgebra, Dates, SHA
+      @test 1 + 1 == 2
+      @test det([1.0 2.0; 3.0 4.0]) ≈ -2.0
+      @test Dates.year(Date(2026, 1, 1)) == 2026
+      @test length(sha256("julia")) == 32
+    '
     runHook postInstallCheck
   '';
 
+  passthru.tests = {
+    testsuite =
+      runCommand "julia-${version}-testsuite"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+          # Tests are flaky on aarch64-darwin for unrelated reasons
+          meta.platforms = lib.platforms.linux;
+        }
+        ''
+          export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
+          # Some tests require read/write access to $HOME.
+          # And $HOME cannot be equal to $TMPDIR as it causes test failures
+          export HOME=$(mktemp -d)
+          # Command lifted from `test/Makefile`.
+          julia \
+            --check-bounds=yes \
+            --startup-file=no \
+            --depwarn=error \
+            ${finalAttrs.finalPackage}/share/julia/test/runtests.jl \
+            --skip internet_required ${toString skip_tests}
+          touch $out
+        '';
+  };
+
   dontStrip = true;
 
   enableParallelBuilding = true;
@@ -218,4 +236,4 @@ stdenv.mkDerivation rec {
     ];
   }
   // extraMeta;
-}
+})
