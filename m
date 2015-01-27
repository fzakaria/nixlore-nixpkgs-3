From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: new package
Date: Tue, 27 Jan 2015 23:08:00 +0000
Message-ID: <6010.patch.92d4ec2ce849@nixpkgs.nixlore.dev>
In-Reply-To: <6010@nixpkgs.nixlore.dev>
References: <6010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6010/commits/92d4ec2ce849d6171f94d0415a34b706a777dfb2
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/zeal/default.nix | 50 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/data/documentation/zeal/default.nix

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
new file mode 100644
index 000000000000..5489d1ef1b1d
--- /dev/null
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub, pkgconfig, qt5, libarchive }:
+
+stdenv.mkDerivation rec {
+  version = "20141123";
+  name = "zeal-${version}";
+
+  src = fetchFromGitHub {
+    owner = "zealdocs";
+    repo = "zeal";
+    rev = "76405f8387d6a82697faab9630c78f31417d8450";
+    sha256 = "1057py3j2flzxyiks031s0mwm9h82v033iqn5cq8sycmrb3ihj2s";
+  };
+
+  buildInputs = [ pkgconfig qt5 libarchive ];
+
+  patchPhase = ''
+    substituteInPlace src/main.cpp \
+      --replace /usr/share/pixmaps/zeal $out/share/pixmaps/zeal
+  '';
+
+  buildPhase = ''
+    qmake PREFIX=$out
+    make
+  '';
+
+  installPhase = ''
+    make INSTALL_ROOT=$out install
+  '';
+
+  preFixup = ''
+    mv $out/usr/bin $out/bin
+    mv $out/usr/share $out/share
+    rmdir $out/usr
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Zeal is a simple offline API documentation browser";
+    longDescription = ''
+      Zeal is a simple offline API documentation browser inspired by Dash (OS X
+      app), available for Linux and Windows.
+    '';
+    homepage = "http://zealdocs.org/";
+    licenses = with stdenv.lib.licenses; [ gpl3 ];
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ skeidel ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4f8c52bb4af..79b36c1ea11d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9337,6 +9337,8 @@ let
 
   xkeyboard_config = xorg.xkeyboardconfig;
 
+  zeal = callPackage ../data/documentation/zeal { };
+
 
   ### APPLICATIONS
 
