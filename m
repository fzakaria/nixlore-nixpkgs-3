From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtstyleplugins: init at 2016-12-01
Date: Sun, 11 Dec 2016 08:46:28 +0000
Message-ID: <21057.patch.0c9e7151ac4b@nixpkgs.nixlore.dev>
In-Reply-To: <21057@nixpkgs.nixlore.dev>
References: <21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21057/commits/0c9e7151ac4bcf2fe1c8d2a505e16dc2dd7a3bc8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qtstyleplugins/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/qtstyleplugins/default.nix

diff --git a/pkgs/development/libraries/qtstyleplugins/default.nix b/pkgs/development/libraries/qtstyleplugins/default.nix
new file mode 100644
index 000000000000..addc13a8c968
--- /dev/null
+++ b/pkgs/development/libraries/qtstyleplugins/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, qmakeHook, pkgconfig, gtk2 }:
+
+stdenv.mkDerivation rec {
+  name = "qtstyleplugins-2016-12-01";
+
+  src = fetchFromGitHub {
+    owner = "qt";
+    repo = "qtstyleplugins";
+    rev = "7aa47640c202cc4a9c16aa7df98191236743c8ba";
+    sha256 = "0pysgn5yhbh85rv7syvf2w9g1gj1z1nwspjri39dc95vj108lin5";
+  };
+
+  buildInputs = [ qmakeHook pkgconfig gtk2 ];
+
+  installPhase = ''
+    make INSTALL_ROOT=$NIX_QT5_TMP install
+    mv $NIX_QT5_TMP/$NIX_QT5_TMP $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Additional style plugins for Qt5, including BB10, GTK+, Cleanlooks, Motif, Plastique";
+    homepage = http://blog.qt.io/blog/2012/10/30/cleaning-up-styles-in-qt5-and-adding-fusion/;
+    license = licenses.lgpl21;
+    maintainers = [ maintainers.gnidorah ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4667c90de096..a505e4eef2cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9062,6 +9062,8 @@ in
       withQt5 = true;
     };
 
+    qtstyleplugins = callPackage ../development/libraries/qtstyleplugins { };
+
     quazip = callPackage ../development/libraries/quazip {
       qt = qtbase;
     };
