From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: enable tests, modernize
Date: Wed, 16 Dec 2026 17:10:43 +0000
Message-ID: <603281.patch.93d06c680b45@nixpkgs.nixlore.dev>
In-Reply-To: <603281@nixpkgs.nixlore.dev>
References: <603281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603281/commits/93d06c680b4580876c1b7b80dfe08fd8c5555705
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index e242d985533f..0492bd6a3bd9 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -19,19 +19,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hs54BKP9SYs/04QJNlaHGBx88kpLeWCY74eZF+phBLA=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.libunwind ];
 
+  # Python required by Cmake at configure time for Luau.GoldenTest
+  # https://github.com/luau-lang/luau/blob/0.750/CMakeLists.txt#L342-L362
+  nativeCheckInputs = [ python3 ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LUAU_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 -t $out/bin luau
-    install -Dm755 -t $out/bin luau-analyze
-    install -Dm755 -t $out/bin luau-compile
+    install -Dm755 -t $out/bin luau luau-analyze luau-compile
 
     runHook postInstall
   '';
@@ -43,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     ./Luau.UnitTest
     ./Luau.Conformance
+    ./Luau.CLI.Test
+    ./Luau.PropTest
+    cmake --build . -t Luau.GoldenTest
 
     runHook postCheck
   '';
@@ -58,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       prince213
       HeitorAugustoLN
+      jerryx77
     ];
     mainProgram = "luau";
   };
