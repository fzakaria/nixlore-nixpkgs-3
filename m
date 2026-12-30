From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hyperframe: add h2 to passthru.tests
Date: Wed, 30 Dec 2026 04:58:23 +0000
Message-ID: <609281.patch.7941d3787e3e@nixpkgs.nixlore.dev>
In-Reply-To: <609281@nixpkgs.nixlore.dev>
References: <609281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609281/commits/7941d3787e3eab570a53aea5ad8c731de6996ae3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperframe/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hyperframe/default.nix b/pkgs/development/python-modules/hyperframe/default.nix
index 841a1c6286a0..f18cf06171c7 100644
--- a/pkgs/development/python-modules/hyperframe/default.nix
+++ b/pkgs/development/python-modules/hyperframe/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   setuptools-scm,
   pytestCheckHook,
+  h2,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -28,6 +29,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "hyperframe" ];
 
+  passthru.tests = {
+    inherit h2;
+  };
+
   meta = {
     changelog = "https://github.com/python-hyper/hyperframe/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "HTTP/2 framing layer for Python";
