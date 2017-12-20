From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werkzeug: 0.12.2 -> 0.13
Date: Wed, 20 Dec 2017 01:23:07 +0000
Message-ID: <32875.patch.603937b28924@nixpkgs.nixlore.dev>
In-Reply-To: <32875@nixpkgs.nixlore.dev>
References: <32875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32875/commits/603937b28924601e113314b990a6d16563226a22
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/werkzeug/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index 5979d895a747..9f486279aee2 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -5,11 +5,11 @@
 buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "Werkzeug";
-  version = "0.12.2";
+  version = "0.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "09mv4cya3lywkn4mi3qrqmjgwiw99kdk03dk912j8da6ny3pnflh";
+    sha256 = "1lxbwi9qwlqcbp3c5zfg5d52isj57ncwlspv2d0q41d5k3yfaik2";
   };
 
   LC_ALL = "en_US.UTF-8";
@@ -17,9 +17,13 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ itsdangerous ];
   buildInputs = [ pytest requests glibcLocales ];
 
+  checkPhase = ''
+    py.test
+  '';
+
   meta = with stdenv.lib; {
-    homepage = http://werkzeug.pocoo.org/;
-    description = "A WSGI utility library for Python";
+    homepage = https://www.palletsprojects.com/p/werkzeug/;
+    description = "The comprehensive WSGI web application library";
     license = licenses.bsd3;
   };
 }
