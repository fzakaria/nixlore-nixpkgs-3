From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uncertainties: 3.2.4 -> 3.3.0
Date: Wed, 30 Dec 2026 17:02:31 +0000
Message-ID: <609503.patch.a7f4554e2f9c@nixpkgs.nixlore.dev>
In-Reply-To: <609503@nixpkgs.nixlore.dev>
References: <609503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609503/commits/a7f4554e2f9c24826a60749b3bc7796c3e6ab887
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmfit/uncertainties/compare/3.2.4...3.3.0
---
 pkgs/development/python-modules/uncertainties/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 346885fdbe14..06500eae7f94 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -12,19 +12,20 @@
 
   # tests
   pytestCheckHook,
+  pytest-benchmark,
   scipy,
 }:
 
 buildPythonPackage rec {
   pname = "uncertainties";
-  version = "3.2.4";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmfit";
     repo = "uncertainties";
     tag = version;
-    hash = "sha256-XfEiE27azEBNCZ6sIBncJI1cYocoXwgxEkclVgR5O34=";
+    hash = "sha256-eLR+32KHPFeJEIyVcPQysihsMxh1xjvan01IMhR5t0w=";
   };
 
   build-system = [
@@ -36,6 +37,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-benchmark
     scipy
   ]
   ++ optional-dependencies.arrays;
