From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python.pkgs.guzzle_sphinx_theme: nitpicks
Date: Wed, 11 Oct 2017 23:10:07 +0000
Message-ID: <30334.patch.016664a80cfe@nixpkgs.nixlore.dev>
In-Reply-To: <30334@nixpkgs.nixlore.dev>
References: <30334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30334/commits/016664a80cfe8632a99c5f1e85ccd67cb63a4531
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guzzle_sphinx_theme/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 20 +--------------
 2 files changed, 26 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/guzzle_sphinx_theme/default.nix

diff --git a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
new file mode 100644
index 000000000000..e0b36de56729
--- /dev/null
+++ b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, sphinx, fetchPypi }:
+
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "guzzle_sphinx_theme";
+  version = "0.7.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1rnkzrrsbnifn3vsb4pfaia3nlvgvw6ndpxp7lzjrh23qcwid34v";
+  };
+
+  doCheck = false; # no tests
+
+  propagatedBuildInputs = [ sphinx ];
+
+  meta = with stdenv.lib; {
+    description = "Sphinx theme used by Guzzle: http://guzzlephp.org";
+    homepage = https://github.com/guzzle/guzzle_sphinx_theme/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ flokli ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a843fc26ec8..4fbf5333917a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20554,25 +20554,7 @@ in {
     };
   });
 
-  sphinx_guzzle_theme = buildPythonPackage (rec {
-    version = "0.7.11";
-    name = "sphinx_guzzle_theme-${version}";
-
-    src = pkgs.fetchurl {
-      url = "https://github.com/guzzle/guzzle_sphinx_theme/archive/${version}.tar.gz";
-      sha256 = "f5f0e3d541c09ace912e0fa75dafd46f5a54314a929913c7de9709e677d5aa09";
-    };
-
-    buildInputs = with self; [ sphinx ];
-
-    meta = with stdenv.lib; {
-      description = "Sphinx theme used by Guzzle: http://guzzlephp.org";
-      homepage = https://github.com/guzzle/guzzle_sphinx_theme/;
-      license = licenses.mit;
-      maintainers = with maintainers; [ flokli ];
-      platforms = platforms.unix;
-    };
-  });
+  guzzle_sphinx_theme = callPackage ../development/python-modules/guzzle_sphinx_theme { };
 
   sphinx-testing = callPackage ../development/python-modules/sphinx-testing { };
 
