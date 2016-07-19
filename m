From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5ct: init at 0.24
Date: Tue, 19 Jul 2016 03:46:55 +0000
Message-ID: <17093.patch.fcfec7507b3d@nixpkgs.nixlore.dev>
In-Reply-To: <17093@nixpkgs.nixlore.dev>
References: <17093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17093/commits/fcfec7507b3db27d1f17091602057f510591bb97
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qt5ct/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/qt5ct/default.nix

diff --git a/pkgs/tools/misc/qt5ct/default.nix b/pkgs/tools/misc/qt5ct/default.nix
new file mode 100644
index 000000000000..dd94e379eed9
--- /dev/null
+++ b/pkgs/tools/misc/qt5ct/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, qtbase, qtsvg, qttools, qmakeHook, makeQtWrapper}:
+
+stdenv.mkDerivation rec {
+  name = "qt5ct-${version}";
+  version = "0.24";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qt5ct/qt5ct-${version}.tar.bz2";
+    sha256 = "0k62nd945pbgkshycijzrgdyrwj5kcswk33slaj7hr7d6r7bmb6p";
+  };
+
+  buildInputs = [ qtbase qtsvg ];
+  nativeBuildInputs = [ makeQtWrapper qmakeHook qttools ];
+
+  preConfigure = ''
+    qmakeFlags="$qmakeFlags PLUGINDIR=$out/lib/qt5/plugins/platformthemes/"
+  '';
+
+  preFixup = ''
+    wrapQtProgram $out/bin/qt5ct
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Qt5 Configuration Tool";
+    homepage = https://www.opendesktop.org/content/show.php?content=168066;
+    platforms = platforms.linux;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ralith ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d606e24612a..9a1759183dc9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8903,6 +8903,8 @@ in
 
   qt5 = self.qt56;
 
+  qt5ct = qt5.callPackage ../tools/misc/qt5ct { };
+
   qt5LibsFun = self: with self; {
 
     accounts-qt = callPackage ../development/libraries/accounts-qt { };
