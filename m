From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] themix-import-images: enable python packages
Date: Wed, 06 May 2020 04:52:50 +0000
Message-ID: <87054.patch.383ceb06b693@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/383ceb06b693883863b454e29c021f9fea3fc424
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/themix/import-images/default.nix     | 14 +++++++------
 .../python-modules/colorthief/default.nix     | 21 +++++++++++++++++++
 .../python-modules/colorz/default.nix         | 21 +++++++++++++++++++
 .../python-modules/haishoku/default.nix       | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++++
 5 files changed, 77 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/colorthief/default.nix
 create mode 100644 pkgs/development/python-modules/colorz/default.nix
 create mode 100644 pkgs/development/python-modules/haishoku/default.nix

diff --git a/pkgs/applications/misc/themix/import-images/default.nix b/pkgs/applications/misc/themix/import-images/default.nix
index 3073ff0b4844..bfd303901d4a 100644
--- a/pkgs/applications/misc/themix/import-images/default.nix
+++ b/pkgs/applications/misc/themix/import-images/default.nix
@@ -1,8 +1,7 @@
-{ stdenv, themix-gui, python3
-# TODO: These optional python packages are not available in nixpkgs.
-# , enableColorthief ? false
-# , enableColorz ? false
-# , enableHaishoku ? false
+{ lib, stdenv, themix-gui, python3
+, enableColorthief ? true
+, enableColorz ? true
+, enableHaishoku ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -10,7 +9,10 @@ stdenv.mkDerivation rec {
 
   inherit (themix-gui) version src;
 
-  propagatedBuildInputs = with python3.pkgs; [ pillow ];
+  propagatedBuildInputs = with python3.pkgs; [ pillow ]
+    ++ lib.optionals enableColorthief [ colorthief ]
+    ++ lib.optionals enableColorz [ colorz ]
+    ++ lib.optionals enableHaishoku [ haishoku ];
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/development/python-modules/colorthief/default.nix b/pkgs/development/python-modules/colorthief/default.nix
new file mode 100644
index 000000000000..f17b2a792f6b
--- /dev/null
+++ b/pkgs/development/python-modules/colorthief/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, pillow }:
+
+buildPythonPackage rec {
+  pname = "colorthief";
+  version = "0.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08bjsmmkihyksms2vgndslln02rvw56lkxz28d39qrnxbg4v1707";
+  };
+
+  propagatedBuildInputs = [ pillow ];
+
+  meta = with lib; {
+    description = "Module for grabbing the color palette from an image";
+    homepage = "https://github.com/fengsp/color-thief-py";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mnacamura ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/colorz/default.nix b/pkgs/development/python-modules/colorz/default.nix
new file mode 100644
index 000000000000..67698087b67e
--- /dev/null
+++ b/pkgs/development/python-modules/colorz/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, pillow, scipy }:
+
+buildPythonPackage rec {
+  pname = "colorz";
+  version = "1.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ghd90lgplf051fs5n5bb42zffd3fqpgzkbv6bhjw7r8jqwgcky0";
+  };
+
+  propagatedBuildInputs = [ pillow scipy ];
+
+  meta = with lib; {
+    description = "Python color scheme generator";
+    homepage = "https://github.com/metakirby5/colorz";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mnacamura ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/haishoku/default.nix b/pkgs/development/python-modules/haishoku/default.nix
new file mode 100644
index 000000000000..2c317d9d36a4
--- /dev/null
+++ b/pkgs/development/python-modules/haishoku/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, pillow }:
+
+buildPythonPackage rec {
+  pname = "haishoku";
+  version = "1.1.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m6bzxlm4pfdpjr827k1zy9ym3qn411lpw5wiaqq2q2q0d6a3fg4";
+  };
+
+  propagatedBuildInputs = [ pillow ];
+
+  meta = with lib; {
+    description = "Tool for grabbing dominant color palette from images";
+    homepage = "https://github.com/LanceGin/haishoku";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mnacamura ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39c7940c6102..bafcd319af22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1463,6 +1463,10 @@ in {
 
   colorspacious = callPackage ../development/python-modules/colorspacious { };
 
+  colorthief = callPackage ../development/python-modules/colorthief { };
+
+  colorz = callPackage ../development/python-modules/colorz { };
+
   colour = callPackage ../development/python-modules/colour { };
 
   commandparse = callPackage ../development/python-modules/commandparse { };
@@ -2973,6 +2977,8 @@ in {
 
   ha-ffmpeg = callPackage ../development/python-modules/ha-ffmpeg { };
 
+  haishoku = callPackage ../development/python-modules/haishoku { };
+
   halo = callPackage ../development/python-modules/halo { };
 
   handout = callPackage ../development/python-modules/handout { };
