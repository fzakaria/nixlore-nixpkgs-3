From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.ha-philipsjs: 3.3.4 -> 3.3.1
Date: Sat, 02 Jan 2027 05:24:52 +0000
Message-ID: <610441.patch.af0738b6d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/af0738b6d2b80c9fab38e9c358cd07786a358ad4
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielperna84/ha-philipsjs/compare/3.2.4...3.3.1

Changelog: https://github.com/danielperna84/ha-philipsjs/releases/tag/3.3.1
---
 pkgs/development/python-modules/ha-philipsjs/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ha-philipsjs/default.nix b/pkgs/development/python-modules/ha-philipsjs/default.nix
index 99624cd564cb..791946497299 100644
--- a/pkgs/development/python-modules/ha-philipsjs/default.nix
+++ b/pkgs/development/python-modules/ha-philipsjs/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "ha-philipsjs";
-  version = "3.3.4"; # FIXME Can we check metadata again?
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielperna84";
     repo = "ha-philipsjs";
     tag = version;
-    hash = "sha256-Ui15KtTpyfVTHmiHNVx/99qiUtKLZeyOOtAuQvfnU8k=";
+    hash = "sha256-xEio6SBwwGokDYLJw38FnH2ImDYqjAiOXerPmv+Oq10=";
   };
 
   build-system = [ setuptools ];
@@ -39,9 +39,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "haphilipsjs" ];
 
-  # the tag 3.3.4 actually corresponds to version 3.2.4
-  dontCheckPythonMetadata = true;
-
   meta = {
     description = "Library to interact with Philips TVs with jointSPACE API";
     homepage = "https://github.com/danielperna84/ha-philipsjs";
