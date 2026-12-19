From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/54] python3Packages.amshan: 2.1.1 -> 2.4.0
Date: Sat, 19 Dec 2026 22:24:25 +0000
Message-ID: <604828.patch.281431bffb1c@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/281431bffb1c36c919eb757ff1558a11c092e042
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222425.6OoDOOfVMNJ6zoocsUCjsYZ60NPBtDN54Gfn_tvbTkQ@z>

Diff: https://github.com/toreamun/amshan/compare/2.1.1...2.4.0
---
 .../python-modules/amshan/default.nix            | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/amshan/default.nix b/pkgs/development/python-modules/amshan/default.nix
index f019474e89b4..69776e3edd87 100644
--- a/pkgs/development/python-modules/amshan/default.nix
+++ b/pkgs/development/python-modules/amshan/default.nix
@@ -3,36 +3,40 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  setuptools-scm,
   construct,
-  paho-mqtt,
-  pyserial-asyncio,
+  hypothesis,
+  pytest-asyncio,
   pytestCheckHook,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "amshan";
-  version = "2.1.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "toreamun";
     repo = "amshan";
     rev = version;
-    hash = "sha256-aw0wTqb2s84STVUN55h6L926pXwaMSppBCfXZVb87w0=";
+    hash = "sha256-TuIhTQNwut0UQ/uBY0W32SeXkD0DD7Q2Cy8a0HtZ0UQ=";
   };
 
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = [
     construct
-    paho-mqtt
-    pyserial-asyncio
   ];
 
   nativeCheckInputs = [
+    hypothesis
+    pytest-asyncio
     pytestCheckHook
+    syrupy
   ];
 
   pythonImportsCheck = [ "han" ];
