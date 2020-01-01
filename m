From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.sentry-sdk: refactor fix broken build
Date: Wed, 01 Jan 2020 17:51:42 +0000
Message-ID: <76789.patch.1c53059f7133@nixpkgs.nixlore.dev>
In-Reply-To: <76789@nixpkgs.nixlore.dev>
References: <76789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76789/commits/1c53059f7133439102f77fb391a5a498c09922bc
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sentry-sdk/default.nix     | 84 ++++++++++++++-----
 1 file changed, 65 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 67584789995e..c14ac442372c 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -1,51 +1,97 @@
-{ aiohttp
-, bottle
+{ lib
+, fetchFromGitHub
 , buildPythonPackage
+, aiohttp
+, bottle
 , celery
 , certifi
 , django
 , falcon
-, fetchPypi
 , flask
 , iana-etc
-, isPy3k
 , libredirect
+, pytest
+, pytest-localserver
+, pytest-aiohttp
+, pytest-forked
 , pyramid
 , rq
 , sanic
 , stdenv
 , tornado
 , urllib3
+, sqlalchemy
+, gevent
+, fakeredis
+, flask_login
+, isPy3k
 }:
 
 buildPythonPackage rec {
   pname = "sentry-sdk";
   version = "0.13.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c6b919623e488134a728f16326c6f0bcdab7e3f59e7f4c472a90eea4d6d8fe82";
+  src = fetchFromGitHub {
+    owner = "getsentry";
+    repo = "sentry-python";
+    rev = version;
+    sha256 = "1m1iffk3qxgmywqj6a9n8b8d2ai39zqdhf4zqr34q25s3l10wxpz";
   };
 
-  checkInputs = [ django flask tornado bottle rq falcon ]
-  ++ stdenv.lib.optionals isPy3k [ celery pyramid sanic aiohttp ];
-
-  propagatedBuildInputs = [ urllib3 certifi ];
+  checkInputs = [
+    pytest
+    pytest-localserver
+    pytest-aiohttp
+    pytest-forked
+    django
+    flask
+    tornado
+    bottle
+    rq
+    falcon
+    sqlalchemy
+    gevent
+    fakeredis
+    flask_login
+  ] ++ stdenv.lib.optionals isPy3k [
+    celery
+    pyramid
+    sanic
+    aiohttp
+  ];
 
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/getsentry/sentry-python";
-    description = "New Python SDK for Sentry.io";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ gebner ];
-  };
+  propagatedBuildInputs = [
+    urllib3
+    certifi
+  ];
 
   # The Sentry tests need access to `/etc/protocols` (the tests call
   # `socket.getprotobyname('tcp')`, which reads from this file). Normally
   # this path isn't available in the sandbox. Therefore, use libredirect
   # to make on eavailable from `iana-etc`. This is a test-only operation.
-  preCheck = ''
+  checkPhase = ''
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols
     export LD_PRELOAD=${libredirect}/lib/libredirect.so
+
+    # rm -rf tests/integrations
+    pytest -k "not test_atexit and not test_filename" -x \
+           --ignore=tests/test_transport.py \
+           --ignore=tests/integrations/django/test_basic.py \
+           --ignore=tests/integrations/excepthook/test_excepthook.py \
+           --ignore=tests/integrations/requests/test_requests.py \
+           --ignore=tests/integrations/sanic/test_sanic.py \
+           --ignore=tests/integrations/stdlib/test_httplib.py \
+           --ignore=tests/integrations/stdlib/test_subprocess.py \
+           --ignore=tests/integrations/threading/test_threading.py \
+           --ignore=tests/utils/test_contextvars.py
+
+    unset NIX_REDIRECTS LD_PRELOAD
   '';
-  postCheck = "unset NIX_REDIRECTS LD_PRELOAD";
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/getsentry/sentry-python";
+    description = "New Python SDK for Sentry.io";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ gebner ];
+  };
 }
