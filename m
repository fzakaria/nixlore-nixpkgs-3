From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atom_beta: init at 1.7.0-beta0
Date: Sat, 19 Mar 2016 20:50:07 +0000
Message-ID: <14062.patch.dc88ba0e9f08@nixpkgs.nixlore.dev>
In-Reply-To: <14062@nixpkgs.nixlore.dev>
References: <14062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14062/commits/dc88ba0e9f08f88b0d7e2cc25bcfe7c953c6bfee
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 16 ++++++++++++++--
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index de857b7a8c6e..e372ee308698 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, buildEnv, makeDesktopItem, makeWrapper, zlib, glib, alsaLib
 , dbus, gtk, atk, pango, freetype, fontconfig, libgnome_keyring3, gdk_pixbuf
 , gvfs, cairo, cups, expat, libgpgerror, nspr, gconf, nss, xorg, libcap, systemd
+, version ? "1.6.0"
 }:
 
 let
@@ -16,11 +17,13 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "atom-${version}";
-  version = "1.6.0";
+  inherit version;
 
   src = fetchurl {
     url = "https://github.com/atom/atom/releases/download/v${version}/atom-amd64.deb";
-    sha256 = "1izp2fwxk4rrksdbhcaj8fn0aazi7brid72n1vp7f49adrkqqc1b";
+    sha256 = if version == "1.6.0" then "1izp2fwxk4rrksdbhcaj8fn0aazi7brid72n1vp7f49adrkqqc1b"
+              else if version == "1.7.0-beta0" then "1c0yazz38pl4q362db6m8c836x5k7fm69dq74nmkafr5fia5qw9w"
+              else throw ("atom: unknown version " ++ version);
     name = "${name}.deb";
   };
 
@@ -31,6 +34,15 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out
     ar p $src data.tar.gz | tar -C $out -xz ./usr
+
+    # normalize atom suffixes for beta
+    if [[ -d $out/usr/share/atom-beta ]]; then
+      mv -T $out/usr/share/atom-beta/ $out/usr/share/atom/
+      mv $out/usr/share/applications/atom-beta.desktop $out/usr/share/applications/atom.desktop
+      mv $out/usr/bin/atom-beta $out/usr/bin/atom
+      mv $out/usr/bin/apm-beta $out/usr/bin/apm
+    fi
+
     substituteInPlace $out/usr/share/applications/atom.desktop \
       --replace /usr/share/atom $out/bin
     mv $out/usr/* $out/
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e56476c9b6a..55c71153964f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11599,6 +11599,8 @@ let
     gconf = gnome.GConf;
   };
 
+  atom_beta = atom.override { version = "1.7.0-beta0"; };
+
   aseprite = callPackage ../applications/editors/aseprite {
     giflib = giflib_4_1;
   };
