From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.asyncssh: use finalAttrs
Date: Thu, 24 Dec 2026 09:41:06 +0000
Message-ID: <606832.patch.339d750a4613@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/339d750a4613c058c110e25a4e594c8ce9eb2501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094106.7dPYPWmbO-Pkr-RGR7DlcUoZnexZmT5qZDbx_I4d6Mg@z>

(cherry picked from commit e282f2f2789b4e371c869def0a6446fbff8ad3f5)
---
 pkgs/development/python-modules/asyncssh/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index d691bea83589..595ef16723a8 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -18,7 +18,7 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "asyncssh";
   version = "2.24.2";
   pyproject = true;
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ronf";
     repo = "asyncssh";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-wby8Jo9m5YyJIRlu4XJALMT1XlOSeXE6w14PqmQXS9o=";
   };
 
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     openssl
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   patches = [
     # Reverts https://github.com/ronf/asyncssh/commit/4b3dec994b3aa821dba4db507030b569c3a32730
@@ -81,7 +81,7 @@ buildPythonPackage rec {
   meta = {
     description = "Asynchronous SSHv2 Python client and server library";
     homepage = "https://asyncssh.readthedocs.io/";
-    changelog = "https://github.com/ronf/asyncssh/blob/v${version}/docs/changes.rst";
+    changelog = "https://github.com/ronf/asyncssh/blob/${finalAttrs.src.tag}/docs/changes.rst";
     license =
       with lib.licenses;
       OR [
@@ -90,4 +90,4 @@ buildPythonPackage rec {
       ];
     maintainers = [ ];
   };
-}
+})
