From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] sv-lang: 12.2 -> 12.3
Date: Sat, 02 Jan 2027 14:10:52 +0000
Message-ID: <610635.patch.d5d096c704a2@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/d5d096c704a2504c641f727af74554f5621f0220
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MikePopoloski/slang/compare/v12.2...v12.3
---
 pkgs/by-name/sv/sv-lang/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 799369b81b65..700ee30584f5 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -15,29 +15,30 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sv-lang";
-  version = "12.2";
+  version = "12.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l0Me0m/x6iaRF8js8laWhqY3DarZdRDrG02wydzLegk=";
+    hash = "sha256-NX0F7l4ECgtuubnW40kQndPF0nU5Tl5uX6zh3WafDlo=";
   };
 
   cmakeFlags = [
     # fix for https://github.com/NixOS/nixpkgs/issues/144170
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
 
     (lib.cmakeBool "SLANG_USE_SYSTEM_FMT" true)
     (lib.cmakeBool "SLANG_USE_SYSTEM_BOOST" true)
     (lib.cmakeBool "SLANG_USE_SYSTEM_TOMLPLUSPLUS" true)
 
-    "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
+    (lib.cmakeBool "SLANG_INCLUDE_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  __structuredAttrs = true;
-
   nativeBuildInputs = [
     cmake
     python3
@@ -48,8 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.clang-tools
   ];
 
-  strictDeps = true;
-
   buildInputs = [
     boost
     fmt
