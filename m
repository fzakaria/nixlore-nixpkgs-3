From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cisa: set passthru.cmake-config
Date: Mon, 14 Dec 2026 22:49:38 +0000
Message-ID: <602534.patch.4904f03ce4d9@nixpkgs.nixlore.dev>
In-Reply-To: <602534@nixpkgs.nixlore.dev>
References: <602534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602534/commits/4904f03ce4d94a72ce44fc1fe1f3c6aa9fbaf513
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cista/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cista/package.nix b/pkgs/by-name/ci/cista/package.nix
index 84e74ac266d3..40783c997a40 100644
--- a/pkgs/by-name/ci/cista/package.nix
+++ b/pkgs/by-name/ci/cista/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,13 +19,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = [ "-DCISTA_INSTALL=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "CISTA_INSTALL" true) ];
+
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
 
   meta = {
     homepage = "https://cista.rocks";
     description = "Simple, high-performance, zero-copy C++ serialization & reflection library";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sigmanificient ];
+    cmakeConfigModules = [ "cista" ];
     platforms = lib.platforms.all;
   };
 })
