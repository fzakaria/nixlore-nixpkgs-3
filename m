From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.img2pdf: init at 0.2.4
Date: Sat, 25 Nov 2017 23:51:35 +0000
Message-ID: <32053.patch.3eb20855a546@nixpkgs.nixlore.dev>
In-Reply-To: <32053@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053/commits/3eb20855a546e74f4b4db857d183b5613e69759f
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/img2pdf/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/img2pdf/default.nix

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
new file mode 100644
index 000000000000..1c587e7b93b5
--- /dev/null
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isPyPy,
+  pillow,
+  pdfrw
+}:
+
+buildPythonPackage rec {
+  pname = "img2pdf";
+  version = "0.2.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1bn9zzsmg4k41wmx1ldmj8a4yfj807p8r0a757lm9yrv7bx702ql";
+  };
+
+  propagatedBuildInputs = [
+    pillow
+    pdfrw
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://gitlab.mister-muffin.de/josch/img2pdf;
+    description = "Losslessly convert raster images to PDF. ";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ hyper_ch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84998126b97d..dc51746ebfda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9711,6 +9711,7 @@ in {
     };
   };
 
+  img2pdf = callPackage ../development/python-modules/img2pdf { };
 
   inflection = buildPythonPackage rec {
      version = "0.3.1";
