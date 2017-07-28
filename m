From: "Amine Chikhaoui" <amine.chikhaoui91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.locustio: use flask 0.10.1 instead of 0.12 which broke tests.
Date: Fri, 28 Jul 2017 11:34:36 +0000
Message-ID: <27712.patch.964be167fbfe@nixpkgs.nixlore.dev>
In-Reply-To: <27712@nixpkgs.nixlore.dev>
References: <27712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27712/commits/964be167fbfe7d040ed26f864cd3a5756ef92e67
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a2a82ea5800..fc4a9ec4bc65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11339,6 +11339,23 @@ in {
     };
   };
 
+  flask_0_10_1 = buildPythonPackage {
+    name = "flask-0.10.1";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/F/Flask/Flask-0.10.1.tar.gz";
+      sha256 = "0wrkavjdjndknhp8ya8j850jq7a1cli4g5a93mg8nh1xz2gq50sc";
+    };
+
+    propagatedBuildInputs = with self; [ itsdangerous click werkzeug jinja2 ];
+
+    meta = {
+      homepage = http://flask.pocoo.org/;
+      description = "A microframework based on Werkzeug, Jinja 2, and good intentions";
+      license = licenses.bsd3;
+    };
+  };
+
   flask_assets = buildPythonPackage rec {
     name = "Flask-Assets-${version}";
     version = "0.12";
@@ -13953,7 +13970,7 @@ in {
       sha256 = "c9ca6fdfe6a6fb187a3d54ddf9b1518196348e8f20537f0a14ca81a264ffafa2";
     };
 
-    propagatedBuildInputs = [ self.msgpack self.requests2 self.flask self.gevent self.pyzmq ];
+    propagatedBuildInputs = [ self.msgpack self.requests2 self.flask_0_10_1 self.gevent self.pyzmq ];
     buildInputs = [ self.mock self.unittest2 ];
 
     meta = {
