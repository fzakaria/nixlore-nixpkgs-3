From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.scrapy: 2.17.0 -> 2.20.0
Date: Wed, 30 Dec 2026 08:09:18 +0000
Message-ID: <609331.patch.f9ff1cbf87e7@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/f9ff1cbf87e78b43cb6696125be2669c6764b3c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230080918.Gp5CzJTzlVInnmvRKWKEjLdf9Lya5TI6-Z47c8OIghE@z>

Diff: https://github.com/scrapy/scrapy/compare/2.17.0...2.20.0

Changelog: https://github.com/scrapy/scrapy/raw/2.20.0/docs/news.rst
---
 .../python-modules/scrapy/default.nix         | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index c03267c6f715..9938b596186d 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -1,13 +1,18 @@
 {
   lib,
   stdenv,
+  aiodns,
+  aioftp,
+  aiohttp,
   botocore,
+  brotli,
   buildPythonPackage,
   cryptography,
   cssselect,
   defusedxml,
   fetchFromGitHub,
-  glibcLocales,
+  formerly,
+  frostwork,
   hatchling,
   httpx,
   installShellFiles,
@@ -18,11 +23,13 @@
   packaging,
   parsel,
   pexpect,
+  platformdirs,
   protego,
   pydispatcher,
   pyftpdlib,
   pyopenssl,
   pytest-asyncio,
+  pytest-rerunfailures,
   pytest-twisted,
   pytest-xdist,
   pytestCheckHook,
@@ -41,14 +48,14 @@
 
 buildPythonPackage rec {
   pname = "scrapy";
-  version = "2.17.0";
+  version = "2.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scrapy";
     repo = "scrapy";
     tag = version;
-    hash = "sha256-4FAZJZc8qsMn93XPNYnnbqecA29DWwh5VNNlCsnib7A=";
+    hash = "sha256-gN1EDNELo0SBpySR/ODqUaR2NNA241+YwCIFfGUqucU=";
   };
 
   pythonRelaxDeps = [
@@ -65,14 +72,21 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    aiodns
+    aioftp
+    aiohttp
+    brotli
     cryptography
     cssselect
     defusedxml
+    formerly
+    frostwork
     itemadapter
     itemloaders
     lxml
     packaging
     parsel
+    platformdirs
     protego
     pydispatcher
     pyopenssl
@@ -86,11 +100,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     botocore
-    glibcLocales
     httpx
     jmespath
     pexpect
     pytest-asyncio
+    pytest-rerunfailures
     pytest-twisted
     pytest-xdist
     pyftpdlib
@@ -172,8 +186,9 @@ buildPythonPackage rec {
   postInstall = ''
     installManPage extras/scrapy.1
     installShellCompletion --cmd scrapy \
-      --zsh extras/scrapy_zsh_completion \
-      --bash extras/scrapy_bash_completion
+      --zsh <("$out/bin/scrapy" complete zsh) \
+      --fish <("$out/bin/scrapy" complete fish) \
+      --bash <("$out/bin/scrapy" complete bash)
   '';
 
   pythonImportsCheck = [ "scrapy" ];
