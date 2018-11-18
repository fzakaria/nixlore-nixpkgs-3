From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.beaker: 1.8.0 -> 1.10.0
Date: Sun, 18 Nov 2018 01:00:23 +0000
Message-ID: <50537.patch.92c88cfc4bcd@nixpkgs.nixlore.dev>
In-Reply-To: <50537@nixpkgs.nixlore.dev>
References: <50537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50537/commits/92c88cfc4bcd89a012db2947ff9a2570922ac3a9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beaker/default.nix         | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index 7a17fd0f1d0a..37e02cdee043 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -9,25 +9,39 @@
 , isPy27
 , funcsigs
 , pycryptopp
+, redis
+, memcached
+, pylibmc
+, pymongo
+, cryptography
 }:
 
 buildPythonPackage rec {
   pname = "Beaker";
-  version = "1.8.0";
+  version = "1.10.0";
 
   # The pypy release do not contains the tests
   src = fetchFromGitHub {
     owner = "bbangert";
     repo = "beaker";
     rev = "${version}";
-    sha256 = "17yfr7a307n8rdl09was4j60xqk2s0hk0hywdkigrpj4qnw0is7g";
+    sha256 = "1xwbl8ggj0xlvih95m2b70cbrsazkzma7g6ivg724m6kh3xfwqhv";
   };
 
-  buildInputs =
-    [ nose
-      mock
-      webtest
-    ];
+  checkInputs = [
+    nose mock webtest redis memcached pylibmc pymongo cryptography
+  ];
+
+  postPatch = ''
+    # fails on import because it tries to make a connection
+    rm tests/test_memcached.py
+  '';
+
+  checkPhase = ''
+    # ignore external tests
+    NOSE_EXCLUDE=".*test_ext_.*" nosetests tests
+  '';
+
   propagatedBuildInputs = [
     sqlalchemy
     pycrypto
@@ -40,4 +54,4 @@ buildPythonPackage rec {
     description = "A Session and Caching library with WSGI Middleware";
     maintainers = with lib.maintainers; [ garbas domenkozar ];
   };
-}
\ No newline at end of file
+}
