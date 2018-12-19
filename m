From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Flexget: 2.17.14 -> 2.17.20 & Python: 2.7 -> 3.6
Date: Wed, 19 Dec 2018 16:00:14 +0000
Message-ID: <52529.patch.828eb2c2a621@nixpkgs.nixlore.dev>
In-Reply-To: <52529@nixpkgs.nixlore.dev>
References: <52529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52529/commits/828eb2c2a621fdd1f4f301e0868698d182993cab
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flexget/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index 3fec84d224f0..b2509d0b0d1e 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -1,4 +1,4 @@
-{ lib, python
+{ lib, python36, python27
 , delugeSupport ? true, deluge ? null
 }:
 
@@ -10,7 +10,7 @@ assert delugeSupport -> deluge != null;
 # -- Mic92
 
 let
-  python' = python.override { inherit packageOverrides; };
+  python' = python36.override { inherit packageOverrides; };
 
   packageOverrides = self: super: {
     sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {
@@ -36,22 +36,25 @@ with python'.pkgs;
 
 buildPythonApplication rec {
   pname = "FlexGet";
-  version = "2.17.14";
+  version = "2.17.20";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1wh12nspjzsgb0a7qp67s4k8wssbhhf500s8x8mx2smb1mgy4xzz";
+    sha256 = "1hw16rn3wsc3adkx5ja16cxc9ic7jv2hhkcbxfb7wkym5r4gk7m0";
   };
 
   postPatch = ''
     # remove dependency constraints
     sed 's/==\([0-9]\.\?\)\+//' -i requirements.txt
+    # Set python to 3.6
+    sed -i -e 's/py27/py36/g' setup.cfg
   '';
 
   # ~400 failures
   doCheck = false;
 
   propagatedBuildInputs = [
+    python27
     feedparser sqlalchemy pyyaml
     chardet beautifulsoup4 html5lib
     PyRSS2Gen pynzb rpyc jinja2
@@ -61,10 +64,10 @@ buildPythonApplication rec {
     cherrypy flask flask-restful
     flask-restplus flask-compress
     flask_login flask-cors safe
-    pyparsing future zxcvbn-python
+    pyparsing zxcvbn-python
     werkzeug tempora cheroot rebulk
     portend transmissionrpc aniso8601
-    babelfish certifi click futures
+    babelfish certifi click future
     idna itsdangerous markupsafe
     plumbum pytz six tzlocal urllib3
     webencodings werkzeug zxcvbn-python
