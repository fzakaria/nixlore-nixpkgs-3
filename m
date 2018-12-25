From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.wsgiprox: init at 1.5.1
Date: Tue, 25 Dec 2018 07:05:20 +0000
Message-ID: <52814.patch.967e8cdde5a2@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814/commits/967e8cdde5a2e03d7de3edc236032179d4222781
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wsgiprox/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/wsgiprox/default.nix

diff --git a/pkgs/development/python-modules/wsgiprox/default.nix b/pkgs/development/python-modules/wsgiprox/default.nix
new file mode 100644
index 000000000000..295fd1456a81
--- /dev/null
+++ b/pkgs/development/python-modules/wsgiprox/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, certauth
+, gevent
+, mock
+, pytest
+, requests
+, six
+, websocket_client
+, waitress
+}:
+
+buildPythonPackage rec {
+  pname = "wsgiprox";
+  version = "1.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1d0x0ihms5sv9v8nrb65wlih6zcdh0644q6nawkzylmvfpwp2k2c";
+  };
+
+  propagatedBuildInputs = [ certauth six ];
+
+  # Don't provide uwsgi to skip tests that would hang on network access.
+  checkInputs = [ gevent mock pytest requests websocket_client waitress ];
+  checkPhase = ''
+    # Based on https://github.com/webrecorder/wsgiprox/blob/master/setup.py
+    py.test --doctest-module ./wsgiprox wsgiprox -v test/
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "Middleware for adding HTTP/S proxy support to WSGI applications";
+    homepage = https://github.com/webrecorder/wsgiprox;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ivan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f79303479e31..bdf29c3a8eb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4583,6 +4583,8 @@ in {
 
   webtest = callPackage ../development/python-modules/webtest { };
 
+  wsgiprox = callPackage ../development/python-modules/wsgiprox { };
+
   wsgiproxy2 = callPackage ../development/python-modules/wsgiproxy2 { };
 
   xcaplib = callPackage ../development/python-modules/xcaplib { };
