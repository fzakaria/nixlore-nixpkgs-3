From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eventlet: 0.41.3 -> 0.41.4
Date: Thu, 31 Dec 2026 03:31:45 +0000
Message-ID: <609697.patch.63d39b23fd94@nixpkgs.nixlore.dev>
In-Reply-To: <609697@nixpkgs.nixlore.dev>
References: <609697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609697/commits/63d39b23fd941ccb3599d25ac0ab5c007dc96223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eventlet/eventlet/compare/0.41.3...0.41.4

Changelog: https://github.com/eventlet/eventlet/blob/0.41.4/NEWS
---
 .../python-modules/eventlet/default.nix          | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index 9778cca78739..ea850e92253b 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -12,7 +12,6 @@
   dnspython,
   greenlet,
   isPyPy,
-  six,
 
   # tests
   iana-etc,
@@ -22,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "eventlet";
-  version = "0.41.3";
+  version = "0.41.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eventlet";
     repo = "eventlet";
     tag = version;
-    hash = "sha256-XzTaHaDnh6h0RFMnCBJ+sp2EN/l8Tgz8rUVHUkQR8rI=";
+    hash = "sha256-IcEm6iz7nDRw+6fUNKHuyMKmqITxa0L/umlVnqAUAZ4=";
   };
 
   pythonRelaxDeps = lib.optionals isPyPy [ "greenlet" ];
@@ -42,7 +41,6 @@ buildPythonPackage rec {
   dependencies = [
     dnspython
     greenlet
-    six
   ];
 
   nativeCheckInputs = [
@@ -62,19 +60,9 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
-    # AssertionError: Expected single line "pass" in stdout
-    "test_fork_after_monkey_patch"
     # Tests requires network access
     "test_getaddrinfo"
     "test_hosts_no_network"
-    # flaky test, depends on builder performance
-    "test_server_connection_timeout_exception"
-    # broken with openssl 3.4
-    "test_ssl_close"
-    # flaky test
-    "test_send_timeout"
-    # greenlet 3.5.1 compat issue
-    "test_patcher_existing_logging_module_lock"
   ];
 
   pythonImportsCheck = [ "eventlet" ];
