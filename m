From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] yoda: init at 1.6.3
Date: Tue, 18 Oct 2016 22:58:32 +0000
Message-ID: <19666.patch.571d1111feff@nixpkgs.nixlore.dev>
In-Reply-To: <19666@nixpkgs.nixlore.dev>
References: <19666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19666/commits/571d1111feff1595b322c8574142a4c094cbda7f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/physics/yoda/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/physics/yoda/default.nix

diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
new file mode 100644
index 000000000000..658ec4f99ed1
--- /dev/null
+++ b/pkgs/development/libraries/physics/yoda/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, python2Packages, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "yoda-${version}";
+  version = "1.6.5";
+
+  src = fetchurl {
+    url = "http://www.hepforge.org/archive/yoda/YODA-${version}.tar.bz2";
+    sha256 = "1i8lmj63cd3qnxl9k2cb1abap2pirhx7ffinm834wbpy9iszwxql";
+  };
+
+  pythonPath = []; # python wrapper support
+
+  buildInputs = with python2Packages; [ python numpy matplotlib makeWrapper ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+      wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  meta = {
+    description = "Provides small set of data analysis (specifically histogramming) classes";
+    license     = stdenv.lib.licenses.gpl2;
+    homepage    = https://yoda.hepforge.org;
+    platforms   = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13470090d874..32087ed870e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16719,6 +16719,8 @@ in
 
   hepmc = callPackage ../development/libraries/physics/hepmc { };
 
+  yoda = callPackage ../development/libraries/physics/yoda { };
+
   ### MISC
 
   antimicro = qt5.callPackage ../tools/misc/antimicro { };
