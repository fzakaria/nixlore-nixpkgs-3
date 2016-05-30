From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mate-icon-theme-faenza: init at 1.14.1
Date: Mon, 30 May 2016 18:43:09 +0000
Message-ID: <15837.patch.f5dff2cd1479@nixpkgs.nixlore.dev>
In-Reply-To: <15837@nixpkgs.nixlore.dev>
References: <15837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15837/commits/f5dff2cd1479d5c2ade97060dee26384ed1355f4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/default.nix                |  1 +
 .../mate/mate-icon-theme-faenza/default.nix   | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/desktops/mate/mate-icon-theme-faenza/default.nix

diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index bf0050a4ec2f..8758e5a286dd 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -1,4 +1,5 @@
 { callPackage, pkgs }:
 rec {
   mate-common = callPackage ./mate-common { };
+  mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
 }
diff --git a/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix b/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
new file mode 100644
index 000000000000..941b730d7544
--- /dev/null
+++ b/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, autoreconfHook, mate, hicolor_icon_theme }:
+
+stdenv.mkDerivation rec {
+  name = "mate-icon-theme-faenza-${version}";
+  version = "${major-ver}.${minor-ver}";
+  major-ver = "1.14";
+  minor-ver = "0";
+
+  src = fetchurl {
+    url = "http://pub.mate-desktop.org/releases/${major-ver}/${name}.tar.xz";
+    sha256 = "115rbw4rbk8jqbjpbh5bfqjzsbwj5723r6cw96b1xrq1dv4gy4nr";
+  };
+
+  nativeBuildInputs = [ autoreconfHook mate.mate-common ];
+
+  buildInputs = [ hicolor_icon_theme ];
+  
+  meta = {
+    description = "Faenza icon theme from MATE";
+    homepage = "http://mate-desktop.org";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
+  };
+}
