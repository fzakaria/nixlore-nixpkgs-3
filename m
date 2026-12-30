From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hyperframe: add h2 and mitmproxy to passthru.tests
Date: Wed, 30 Dec 2026 04:58:23 +0000
Message-ID: <609281.patch.855ecf6485cc@nixpkgs.nixlore.dev>
In-Reply-To: <609281@nixpkgs.nixlore.dev>
References: <609281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609281/commits/855ecf6485cc94d8e704419f2b2b329dfe356270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperframe/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/hyperframe/default.nix b/pkgs/development/python-modules/hyperframe/default.nix
index 841a1c6286a0..14da0e2e57d3 100644
--- a/pkgs/development/python-modules/hyperframe/default.nix
+++ b/pkgs/development/python-modules/hyperframe/default.nix
@@ -5,6 +5,8 @@
   setuptools,
   setuptools-scm,
   pytestCheckHook,
+  h2,
+  mitmproxy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -28,6 +30,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "hyperframe" ];
 
+  passthru.tests = {
+    inherit h2 mitmproxy;
+  };
+
   meta = {
     changelog = "https://github.com/python-hyper/hyperframe/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "HTTP/2 framing layer for Python";
