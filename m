From: =?utf-8?q?TG_=E2=8A=97_=CE=98?= <*@tg-x.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.serversyncstorage: 1.6.11 -> 1.6.14
Date: Sat, 22 Dec 2018 00:51:34 +0000
Message-ID: <52654.patch.36b9c57d7178@nixpkgs.nixlore.dev>
In-Reply-To: <52654@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654/commits/36b9c57d71781c872fbc3aedb5767571eb0a0fe7
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../serversyncstorage/default.nix             | 44 +++++++++++++------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
index 0e4b6cfa1e47..0217e9bdff45 100644
--- a/pkgs/development/python-modules/serversyncstorage/default.nix
+++ b/pkgs/development/python-modules/serversyncstorage/default.nix
@@ -1,8 +1,7 @@
-{ buildPythonPackage
-, fetchgit
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
 , isPy27
-, testfixtures
-, unittest2
 , webtest
 , pyramid
 , sqlalchemy
@@ -13,29 +12,46 @@
 , pymysql
 , pymysqlsa
 , umemcache
-, WSGIProxy
 , requests
 , pybrowserid
 }:
 
 buildPythonPackage rec {
   pname = "serversyncstorage";
-  version = "1.6.11";
+  version = "1.6.14";
   disabled = !isPy27;
 
-  src = fetchgit {
-    url = https://github.com/mozilla-services/server-syncstorage.git;
-    rev = "refs/tags/${version}";
-    sha256 = "197gj2jfs2c6nzs20j37kqxwi91wabavxnfm4rqmrjwhgqjwhnm0";
+  src = fetchFromGitHub {
+    owner = "mozilla-services";
+    repo = "server-syncstorage";
+    rev = version;
+    sha256 = "08xclxj38rav8yay9cijiavv35jbyf6a9jzr24vgcna8pjjnbbmh";
   };
 
-  checkInputs = [ testfixtures unittest2 webtest ];
   propagatedBuildInputs = [
     pyramid sqlalchemy simplejson mozsvc cornice pyramid_hawkauth pymysql
-    pymysqlsa umemcache WSGIProxy requests pybrowserid
+    pymysqlsa umemcache requests pybrowserid
+    webtest
   ];
 
-  meta = {
-    broken = true; # 2018-11-04
+  postPatch = ''
+    # conflict between WSGIProxy & WSGIProxy2 required by webtest
+    # (which is required by pyramid_hawkauth)
+    sed -i "s/WSGIProxy.*//" requirements.txt
+    sed -i "s/'wsgiproxy',//" setup.py
+
+    # since we disabled tests (which would need WSGIProxy)
+    # lets get rid of the rest of the test dependencies as well:
+    sed -i "s/unittest2.*//; s/webtest.*//; s/testfixtures.*//" requirements.txt
+    sed -i "s/'unittest2',//; s/'webtest',//; s/, 'testfixtures'//" setup.py
+  '';
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "The SyncServer server software, as used by Firefox Sync";
+    homepage = "https://github.com/mozilla-services/server-syncstorage";
+    platforms = platforms.unix;
+    license = licenses.mpl20;
   };
 }
