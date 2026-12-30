From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uncertainties: use finalAttrs
Date: Wed, 30 Dec 2026 17:02:32 +0000
Message-ID: <609503.patch.c518a607ee43@nixpkgs.nixlore.dev>
In-Reply-To: <609503@nixpkgs.nixlore.dev>
References: <609503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609503/commits/c518a607ee4380d0d0aef26809abd24b55766cba
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncertainties/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 06500eae7f94..6601d9aa722c 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -16,7 +16,7 @@
   scipy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "uncertainties";
   version = "3.3.0";
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lmfit";
     repo = "uncertainties";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-eLR+32KHPFeJEIyVcPQysihsMxh1xjvan01IMhR5t0w=";
   };
 
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     pytest-benchmark
     scipy
   ]
-  ++ optional-dependencies.arrays;
+  ++ finalAttrs.passthru.optional-dependencies.arrays;
 
   disabledTests = [
     # Flaky tests, see: https://github.com/lmfit/uncertainties/issues/343
@@ -58,4 +58,4 @@ buildPythonPackage rec {
     ];
     license = lib.licenses.bsd3;
   };
-}
+})
