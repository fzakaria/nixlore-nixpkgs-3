From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] applgrid: init at 1.4.93
Date: Sun, 29 Jan 2017 21:15:04 +0000
Message-ID: <22278.patch.4411af7b528c@nixpkgs.nixlore.dev>
In-Reply-To: <22278@nixpkgs.nixlore.dev>
References: <22278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22278/commits/4411af7b528c341627dabc5bac46ed158e508117
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/physics/applgrid/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/physics/applgrid/default.nix

diff --git a/pkgs/development/libraries/physics/applgrid/default.nix b/pkgs/development/libraries/physics/applgrid/default.nix
new file mode 100644
index 000000000000..7a19837e19ea
--- /dev/null
+++ b/pkgs/development/libraries/physics/applgrid/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, gfortran, lhapdf, root }:
+
+stdenv.mkDerivation rec {
+  name = "applgrid-${version}";
+  version = "1.4.93";
+
+  src = fetchurl {
+    url = "https://www.hepforge.org/archive/applgrid/${name}.tgz";
+    sha256 = "04gpkj2yjvbj4plxjhf9dafndbb04wxl6jss5a2gn1hwzqaj9jk9";
+  };
+
+  buildInputs = [ gfortran lhapdf root ];
+
+  preConfigure = ''
+    substituteInPlace src/Makefile.in --replace "-L\$(subst /libgfortran.a, ,\$(FRTLIB) )" "-L${gfortran}/lib"
+  '' + (if stdenv.isDarwin then ''
+    substituteInPlace src/Makefile.in --replace "gfortran -print-file-name=libgfortran.a" "gfortran -print-file-name=libgfortran.dylib"
+  '' else "");
+
+  enableParallelBuilding = false; # broken
+
+  meta = {
+    description = "The APPLgrid project provides a fast and flexible way to reproduce the results of full NLO calculations with any input parton distribution set in only a few milliseconds rather than the weeks normally required to gain adequate statistics";
+    license     = stdenv.lib.licenses.gpl3;
+    homepage    = http://applgrid.hepforge.org;
+    platforms   = stdenv.lib.platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bac3a556b6e8..bdba2749bb82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17217,6 +17217,8 @@ in
 
   ### SCIENCE / PHYSICS
 
+  applgrid = callPackage ../development/libraries/physics/applgrid { };
+
   fastjet = callPackage ../development/libraries/physics/fastjet { };
 
   fastnlo = callPackage ../development/libraries/physics/fastnlo { };
