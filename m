From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uncertainties: 3.2.4 -> 3.3.0
Date: Wed, 30 Dec 2026 17:02:32 +0000
Message-ID: <609503.patch.3546fb29239e@nixpkgs.nixlore.dev>
In-Reply-To: <609503@nixpkgs.nixlore.dev>
References: <609503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609503/commits/3546fb29239e99bf4e0dffd7903763ba525dbe77
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmfit/uncertainties/compare/3.2.4...3.3.0
---
 pkgs/development/python-modules/uncertainties/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 82a246e65bf3..6601d9aa722c 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -12,19 +12,20 @@
 
   # tests
   pytestCheckHook,
+  pytest-benchmark,
   scipy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "uncertainties";
-  version = "3.2.4";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmfit";
     repo = "uncertainties";
     tag = finalAttrs.version;
-    hash = "sha256-XfEiE27azEBNCZ6sIBncJI1cYocoXwgxEkclVgR5O34=";
+    hash = "sha256-eLR+32KHPFeJEIyVcPQysihsMxh1xjvan01IMhR5t0w=";
   };
 
   build-system = [
@@ -36,6 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-benchmark
     scipy
   ]
   ++ finalAttrs.passthru.optional-dependencies.arrays;
