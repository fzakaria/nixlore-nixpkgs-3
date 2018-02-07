From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.vobject: 0.9.3 -> 0.9.5
Date: Wed, 07 Feb 2018 12:23:58 +0000
Message-ID: <34696.patch.940eafde9862@nixpkgs.nixlore.dev>
In-Reply-To: <34696@nixpkgs.nixlore.dev>
References: <34696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34696/commits/940eafde9862c345d7cee6df887fd1743bb6c6b4
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vobject/default.nix        | 24 +++++++++++++++
 pkgs/top-level/python-packages.nix            | 29 ++-----------------
 2 files changed, 26 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/vobject/default.nix

diff --git a/pkgs/development/python-modules/vobject/default.nix b/pkgs/development/python-modules/vobject/default.nix
new file mode 100644
index 000000000000..f1d625b9c808
--- /dev/null
+++ b/pkgs/development/python-modules/vobject/default.nix
@@ -0,0 +1,24 @@
+{lib, buildPythonPackage, fetchPypi, isPyPy, dateutil}:
+
+buildPythonPackage rec {
+  pname = "vobject";
+  version = "0.9.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hqjgf3ay1m5w1c0k00g5yfpdz1zni5qnr5rh9b8fg9hjvhwlmhg";
+  };
+
+  disabled = isPyPy;
+
+  propagatedBuildInputs = [ dateutil ];
+
+  checkPhase = "python tests.py";
+
+  meta = {
+    description = "Module for reading vCard and vCalendar files";
+    homepage = http://eventable.github.io/vobject/;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1820125b0a58..946a471418bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13302,33 +13302,6 @@ in {
     };
   };
 
-
-
-  vobject = buildPythonPackage rec {
-    version = "0.9.3";
-    name = "vobject-${version}";
-
-    src = pkgs.fetchFromGitHub {
-      owner = "eventable";
-      repo = "vobject";
-      sha256 = "00vbii5awwqwfh5hfklj1q79w7d85gjigvf2imgyb71g03sb8cjv";
-      rev = version;
-    };
-
-    disabled = isPyPy;
-
-    propagatedBuildInputs = with self; [ dateutil ];
-
-    checkPhase = "${python.interpreter} tests.py";
-
-    meta = {
-      description = "Module for reading vCard and vCalendar files";
-      homepage = http://eventable.github.io/vobject/;
-      license = licenses.asl20;
-      maintainers = with maintainers; [ ];
-    };
-  };
-
   pycarddav = buildPythonPackage rec {
     version = "0.7.0";
     name = "pycarddav-${version}";
@@ -22248,6 +22221,8 @@ EOF
 
   vine = callPackage ../development/python-modules/vine { };
 
+  vobject = callPackage ../development/python-modules/vobject { };
+
   whitenoise = callPackage ../development/python-modules/whitenoise { };
 
   wp_export_parser = buildPythonPackage rec {
