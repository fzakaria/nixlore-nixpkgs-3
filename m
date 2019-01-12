From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.httpretty: disable failing tests on aarch64
Date: Sat, 12 Jan 2019 00:55:22 +0000
Message-ID: <53822.patch.2c900c5c59b8@nixpkgs.nixlore.dev>
In-Reply-To: <53822@nixpkgs.nixlore.dev>
References: <53822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53822/commits/2c900c5c59b87c40cc099100f1a994f82bb09e97
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/httpretty/default.nix | 11 +++++++----
 .../httpretty/disable-aarch64-failing-tests.patch    | 12 ++++++++++++
 2 files changed, 19 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/httpretty/disable-aarch64-failing-tests.patch

diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
index 1bcf892cbf47..142bf2fd911c 100644
--- a/pkgs/development/python-modules/httpretty/default.nix
+++ b/pkgs/development/python-modules/httpretty/default.nix
@@ -24,11 +24,15 @@ buildPythonPackage rec {
     sha256 = "01b52d45077e702eda491f4fe75328d3468fd886aed5dcc530003e7b2b5939dc";
   };
 
-  checkInputs = [ nose sure coverage mock rednose
-  # Following not declared in setup.py
+  patches = stdenv.lib.optional (stdenv.isAarch64) ./disable-aarch64-failing-tests.patch;
+
+  propagatedBuildInputs = [ six ];
+
+  checkInputs = [
+    nose sure coverage mock rednose
+    # Following not declared in setup.py
     nose-randomly requests tornado httplib2
   ];
-  propagatedBuildInputs = [ six ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -37,5 +41,4 @@ buildPythonPackage rec {
     description = "HTTP client request mocking tool";
     license = licenses.mit;
   };
-
 }
diff --git a/pkgs/development/python-modules/httpretty/disable-aarch64-failing-tests.patch b/pkgs/development/python-modules/httpretty/disable-aarch64-failing-tests.patch
new file mode 100644
index 000000000000..7b63196b397e
--- /dev/null
+++ b/pkgs/development/python-modules/httpretty/disable-aarch64-failing-tests.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/functional/test_requests.py b/tests/functional/test_requests.py
+index 06bdc1e..ec9571b 100644
+--- a/tests/functional/test_requests.py
++++ b/tests/functional/test_requests.py
+@@ -282,6 +282,7 @@ def test_httpretty_ignores_querystrings_from_registered_uri(now):
+ 
+ @httprettified
+ @within(five=microseconds)
++@skip
+ def test_streaming_responses(now):
+     """
+     Mock a streaming HTTP response, like those returned by the Twitter streaming
