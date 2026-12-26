From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connectrpc: fix tests with pytest 9.2, pytest-timeout 2.5
Date: Sat, 26 Dec 2026 20:31:40 +0000
Message-ID: <607759.patch.4549f0119496@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/4549f0119496021971696b68430c8e12e3e446d3
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/connectrpc/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/connectrpc/default.nix b/pkgs/development/python-modules/connectrpc/default.nix
index b0c45323abb1..02537bc1cc3e 100644
--- a/pkgs/development/python-modules/connectrpc/default.nix
+++ b/pkgs/development/python-modules/connectrpc/default.nix
@@ -32,11 +32,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-/lT/u/yyLZWkU92MgLFq6v1Jh+78O2WcW9/zqLNPTrc=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "timeout = 1800  # 30 min" 'timeout = "1800"'
-  '';
-
   build-system = [ uv-build ];
 
   dependencies = [
@@ -75,6 +70,10 @@ buildPythonPackage (finalAttrs: {
     "test_joint_release_package_versions_match"
   ];
 
+  pytestFlags = [
+    "-oasyncio_default_fixture_loop_scope=function"
+  ];
+
   meta = {
     description = "Server and client runtime library for Connect RPC";
     homepage = "https://github.com/connectrpc/connect-py";
