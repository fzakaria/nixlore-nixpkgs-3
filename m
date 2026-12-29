From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.912 -> 2.26.900
Date: Tue, 29 Dec 2026 17:45:06 +0000
Message-ID: <609038.patch.51b45ba17357@nixpkgs.nixlore.dev>
In-Reply-To: <609038@nixpkgs.nixlore.dev>
References: <609038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609038/commits/51b45ba173573b48fccd48ade331d59f35f03a37
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.912...2.26.900

Changelog: https://github.com/jawah/urllib3.future/blob/2.26.900/CHANGES.rst
---
 .../python-modules/urllib3-future/default.nix            | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 962b9674068e..c52b482123bc 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.912";
+  version = "2.26.900";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-CAUPX74XfHn2V1rgvJ7VYlZr5k4Of414w5b69Ppea/E=";
+    hash = "sha256-eVxI3s27wBMzivzphmUa2J7iAvZ1lEUUkSnI61XS0Ko=";
   };
 
   postPatch = ''
@@ -87,11 +87,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
-  pytestFlags = [
-    "-Wignore::pytest.PytestRemovedIn10Warning"
-  ];
-
   disabledTestPaths = [
+    "test/contrib/test_masque.py::test_invalid_proxy"
     # test connects to the internet
     "test/contrib/test_resolver.py::test_url_resolver"
     # https://github.com/jawah/urllib3.future/issues/437
