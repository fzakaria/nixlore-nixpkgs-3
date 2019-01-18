From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python: wavedrom: init at 0.1
Date: Fri, 18 Jan 2019 01:01:05 +0000
Message-ID: <54234.patch.76aecbab6107@nixpkgs.nixlore.dev>
In-Reply-To: <54234@nixpkgs.nixlore.dev>
References: <54234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54234/commits/76aecbab6107e75a1bd507b6c60a2cd4ad83cb27
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wavedrom/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/wavedrom/default.nix

diff --git a/pkgs/development/python-modules/wavedrom/default.nix b/pkgs/development/python-modules/wavedrom/default.nix
new file mode 100644
index 000000000000..93c47da29804
--- /dev/null
+++ b/pkgs/development/python-modules/wavedrom/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, freefont_ttf
+, glibcLocales
+, librsvg
+, makeFontsConf
+, python
+, attrdict
+, setuptools_scm
+, svgwrite
+}:
+
+buildPythonPackage rec {
+  pname = "wavedrom";
+  version = "0.1";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "006w683zlmmwcw5xz1n5dwg34ims5jg3gl2700ql4wr0myjz6710";
+  };
+  LC_ALL = "en_US.UTF-8";
+
+  checkInputs = [
+    glibcLocales
+    librsvg
+  ];
+
+  propagatedBuildInputs = [
+    attrdict
+    setuptools_scm
+    svgwrite
+  ];
+
+  FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  };
+
+  postPatch = "patchShebangs .";
+
+  checkPhase = ''
+    (cd test && PATH=$out/bin:$PATH ./test.sh)
+  '';
+
+  meta = {
+    description = "WaveDrom compatible python command line";
+    homepage = https://github.com/K4zuki/wavedrompy;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ clacke ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0edbecccb7c5..ea279e593e4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4503,6 +4503,8 @@ in {
 
   vultr = callPackage ../development/python-modules/vultr { };
 
+  wavedrom = callPackage ../development/python-modules/wavedrom { };
+
   waitress = callPackage ../development/python-modules/waitress { };
 
   waitress-django = callPackage ../development/python-modules/waitress-django { };
