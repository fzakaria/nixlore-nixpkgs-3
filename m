From: "Nicolas Barbey" <nicolas.a.barbey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuseiso: init at 20070708
Date: Sun, 30 Aug 2015 20:37:45 +0000
Message-ID: <9565.patch.b4215fdda5df@nixpkgs.nixlore.dev>
In-Reply-To: <9565@nixpkgs.nixlore.dev>
References: <9565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9565/commits/b4215fdda5dfc99842149623ca1060827209eefd
X-GitHub-Login: nbarbey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/fuseiso/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/filesystems/fuseiso/default.nix

diff --git a/pkgs/tools/filesystems/fuseiso/default.nix b/pkgs/tools/filesystems/fuseiso/default.nix
new file mode 100644
index 000000000000..161425ad137b
--- /dev/null
+++ b/pkgs/tools/filesystems/fuseiso/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, pkgconfig, fuse, zlib, glib }:
+
+stdenv.mkDerivation rec {
+  name = "fuseiso-20070708";
+
+  src = fetchurl {
+    url = "http://sourceforge.net/projects/fuseiso/files/fuseiso/20070708/fuseiso-20070708.tar.bz2";
+    sha1 = "fe142556ad35dd7e5dc31a16183232a6e2da7692";  
+  };
+
+  buildInputs = [ pkgconfig fuse zlib glib ];
+
+  meta = {
+    homepage = http://sourceforge.net/projects/fuseiso;
+    description = "FUSE module to mount ISO filesystem images";
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b138b84e6a0..783caa9f1f27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1574,6 +1574,8 @@ let
 
   fsfs = callPackage ../tools/filesystems/fsfs { };
 
+  fuseiso = callPackage ../tools/filesystems/fuseiso { };
+
   fuse_zip = callPackage ../tools/filesystems/fuse-zip { };
 
   fuse_exfat = callPackage ../tools/filesystems/fuse-exfat { };
