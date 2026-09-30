From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.authcaptureproxy: fix tests under current aiohttp
Date: Wed, 30 Sep 2026 16:36:35 +0000
Message-ID: <568727.patch.553db8f9f82f@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/553db8f9f82fe0bfa872b4c73be2d43b4a2edf1d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163635.0KFaubhhDvA0GtBVTOE5CUWw2_TXTIpUricgEDV34PQ@z>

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
index 653fb7779f11..406517bdee53 100644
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
