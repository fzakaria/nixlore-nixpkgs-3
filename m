From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niquests: 3.21.5 -> 3.21.6
Date: Tue, 22 Dec 2026 01:38:18 +0000
Message-ID: <605805.patch.7de9dfbdcb13@nixpkgs.nixlore.dev>
In-Reply-To: <605805@nixpkgs.nixlore.dev>
References: <605805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605805/commits/7de9dfbdcb133d34d658632b4ec93bead4164217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/niquests/compare/v3.21.5...v3.21.6

Changelog: https://github.com/jawah/niquests/blob/v3.21.6/HISTORY.md
---
 pkgs/development/python-modules/niquests/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index 8bebb3f8088d..4570a2e4b03b 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -12,20 +12,21 @@
   pytest-httpbin,
   pytestCheckHook,
   stdenv,
+  trustme,
   urllib3-future,
   wassima,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "niquests";
-  version = "3.21.5";
+  version = "3.21.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "niquests";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lOEuQpMJSzgKt8jw4swgxpmYoZAMROdF964/4nyxr6U=";
+    hash = "sha256-i6ZkKCl3hU93RDWgFOXi/P8/hMXeP+z0dNgI22CrDfQ=";
   };
 
   build-system = [ hatchling ];
@@ -69,11 +70,13 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-httpbin
     pytestCheckHook
+    trustme
   ]
   ++ finalAttrs.passthru.optional-dependencies.socks;
 
   disabledTestPaths = [
     # broken by python-socks v3
+    "tests/test_lowlevel.py::test_async_socks5_proxy_auth"
     "tests/test_lowlevel.py::test_use_proxy_from_environment"
     # tests connect to the internet
     "tests/test_requests.py"
