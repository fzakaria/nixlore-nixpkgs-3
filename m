From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-gsl: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 06:37:53 +0000
Message-ID: <595412.patch.3bc3e82dc9a5@nixpkgs.nixlore.dev>
In-Reply-To: <595412@nixpkgs.nixlore.dev>
References: <595412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595412/commits/3bc3e82dc9a58282e18d2d1e24b99bccb66c7289
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mi/microsoft-gsl/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index 7b93232c32f5..e1c124128363 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -5,16 +5,20 @@
   cmake,
   gtest,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microsoft-gsl";
   version = "4.2.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "GSL";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nWPjUPDx6Wp2BkREkZV+Nr9AUeUzpKlQ5c1CPp2Ks+M=";
   };
 
@@ -22,13 +26,22 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
   ];
-  buildInputs = [ gtest ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "GSL_TEST" finalAttrs.finalPackage.doCheck)
+  ];
 
   # C++17 required by latest gtest
   env.NIX_CFLAGS_COMPILE = "-std=c++17";
 
   doCheck = true;
 
+  checkInputs = [ gtest ];
+
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "C++ Core Guideline support library";
     longDescription = ''
@@ -40,5 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ thoughtpolice ];
+    cmakeConfigModules = [ "Microsoft.GSL" ];
   };
 })
