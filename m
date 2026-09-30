From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] python3Packages.authcaptureproxy: fix tests under current aiohttp
Date: Wed, 30 Sep 2026 16:36:35 +0000
Message-ID: <568727.patch.9865f7536d27@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/9865f7536d27233913320374e2378387c2309c09
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163635.-xGFr5Bev1AJoJ7CA88qENCPeutxWecE_6-6M1hguJY@z>

---
 .../authcaptureproxy/aiohttp-comp.diff          | 17 +++++++++++++++++
 .../python-modules/authcaptureproxy/default.nix |  9 +++++++--
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/authcaptureproxy/aiohttp-comp.diff

diff --git a/pkgs/development/python-modules/authcaptureproxy/aiohttp-comp.diff b/pkgs/development/python-modules/authcaptureproxy/aiohttp-comp.diff
new file mode 100644
index 000000000000..4ff96c2a5e2d
--- /dev/null
+++ b/pkgs/development/python-modules/authcaptureproxy/aiohttp-comp.diff
@@ -0,0 +1,17 @@
+diff --git a/tests/test_regression_headers_and_json_parsing.py b/tests/test_regression_headers_and_json_parsing.py
+index 52822c5..dde28df 100644
+--- a/tests/test_regression_headers_and_json_parsing.py
++++ b/tests/test_regression_headers_and_json_parsing.py
+@@ -59,6 +59,12 @@ class MockProtocol(asyncio.BaseProtocol):
+         def __init__(self):
+             self._reading_paused = False
+ 
++        def pause_reading(self):
++            self._reading_paused = True
++
++        def resume_reading(self, resume_parser: bool = True):
++            self._reading_paused = False
++
+     protocol = MockProtocol()
+ 
+     # aiohttp 3.9: StreamReader(protocol, limit, loop)
diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
index 6371a482e55a..0e48d9335744 100644
--- a/pkgs/development/python-modules/authcaptureproxy/default.nix
+++ b/pkgs/development/python-modules/authcaptureproxy/default.nix
@@ -31,9 +31,14 @@ buildPythonPackage rec {
     hash = "sha256-8R2CEj0Iqnr8tAEjV+N3J4rY2poWdayBjEhbTbpAwYg=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  patches = [
+    # fix tests for aiohttp 3.14
+    ./aiohttp-comp.diff
+  ];
+
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     beautifulsoup4
     httpx
