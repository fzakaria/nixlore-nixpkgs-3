From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] gspell: init at 1.0.0
Date: Tue, 29 Mar 2016 08:33:44 +0000
Message-ID: <14290.patch.691b7a0a94ed@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290/commits/691b7a0a94ed71284695757383167cf5561f47ea
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.20/default.nix             |  2 ++
 pkgs/desktops/gnome-3/3.20/misc/gspell/default.nix | 11 +++++++++++
 pkgs/desktops/gnome-3/3.20/misc/gspell/src.nix     | 10 ++++++++++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/3.20/misc/gspell/default.nix
 create mode 100644 pkgs/desktops/gnome-3/3.20/misc/gspell/src.nix

diff --git a/pkgs/desktops/gnome-3/3.20/default.nix b/pkgs/desktops/gnome-3/3.20/default.nix
index e1de3a0abe1c..9d213894ded1 100644
--- a/pkgs/desktops/gnome-3/3.20/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/default.nix
@@ -371,6 +371,8 @@ let
     webkitgtk = webkitgtk24x;
   };
 
+  gspell = callPackage ./misc/gspell { };
+
   libgames-support = callPackage ./misc/libgames-support { };
 
   libgda = callPackage ./misc/libgda { };
diff --git a/pkgs/desktops/gnome-3/3.20/misc/gspell/default.nix b/pkgs/desktops/gnome-3/3.20/misc/gspell/default.nix
new file mode 100644
index 000000000000..fbb95efb27ac
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.20/misc/gspell/default.nix
@@ -0,0 +1,11 @@
+{ stdenv, fetchurl, pkgconfig, glib, gtk3, enchant, isocodes }:
+
+stdenv.mkDerivation rec {
+  inherit (import ./src.nix fetchurl) name src;
+
+  buildInputs = [ pkgconfig glib gtk3 enchant isocodes ];
+
+  meta = with stdenv.lib; {
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome-3/3.20/misc/gspell/src.nix b/pkgs/desktops/gnome-3/3.20/misc/gspell/src.nix
new file mode 100644
index 000000000000..3758936d175b
--- /dev/null
+++ b/pkgs/desktops/gnome-3/3.20/misc/gspell/src.nix
@@ -0,0 +1,10 @@
+fetchurl: rec {
+  major = "1.0";
+  minor = "0";
+  name = "gspell-${major}.${minor}";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gspell/${major}/${name}.tar.xz";
+    sha256 = "1nkpy005qyrfdklrjnvx5xksd3dv27fmn48wi12q8c8whxy2al3a";
+  };
+}
