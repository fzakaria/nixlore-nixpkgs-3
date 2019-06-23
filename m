From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pythonPackages.pyscreenshot: init at 0.5.1
Date: Sun, 23 Jun 2019 15:42:53 +0000
Message-ID: <63692.patch.f945d76394c8@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692/commits/f945d76394c8ca9ca95a3ecbad0882f33d5d2550
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyscreenshot/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyscreenshot/default.nix

diff --git a/pkgs/development/python-modules/pyscreenshot/default.nix b/pkgs/development/python-modules/pyscreenshot/default.nix
new file mode 100644
index 000000000000..65846760627a
--- /dev/null
+++ b/pkgs/development/python-modules/pyscreenshot/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi, EasyProcess }:
+
+buildPythonPackage rec {
+  pname = "pyscreenshot";
+  version = "0.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "171mpyvxqxjzrj9m6xc1qwyvam4ab62jdazkzkkx830wlqbnvv0r";
+  };
+
+  propagatedBuildInputs = [ EasyProcess ];
+
+  # disabled test because of cyclic dependency with pyvirtualdisplay
+  doCheck = false;
+
+  #checkInputs = [ nose pillow pyvirtualdisplay ];
+  #checkPhase = "nosetests -v easy test_scrot.py test_imagemagick.py";
+
+  meta = with stdenv.lib; {
+    description = "Python screenshot utility";
+    homepage = https://github.com/ponty/pyscreenshot;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 078429f2ab7a..58da4127f59b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2732,6 +2732,8 @@ in {
 
   pyroute2 = callPackage ../development/python-modules/pyroute2 { };
 
+  pyscreenshot = callPackage ../development/python-modules/pyscreenshot { };
+
   pyspf = callPackage ../development/python-modules/pyspf { };
 
   pysptk = callPackage ../development/python-modules/pysptk { };
