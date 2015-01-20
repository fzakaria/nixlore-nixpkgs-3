From: "Ozan Sener" <ozan@ozansener.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New package: avfs-1.0.2
Date: Tue, 20 Jan 2015 15:08:41 +0000
Message-ID: <5871.patch.df08df795b1a@nixpkgs.nixlore.dev>
In-Reply-To: <5871@nixpkgs.nixlore.dev>
References: <5871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5871/commits/df08df795b1ae0ae912db569c3ddd2006d9275db
X-GitHub-Login: ozanvos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/avfs/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/filesystems/avfs/default.nix

diff --git a/pkgs/tools/filesystems/avfs/default.nix b/pkgs/tools/filesystems/avfs/default.nix
new file mode 100644
index 000000000000..1a9a09aaa50f
--- /dev/null
+++ b/pkgs/tools/filesystems/avfs/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, pkgconfig, fuse, xz }:
+
+stdenv.mkDerivation rec {
+  name = "avfs-${version}";
+  version = "1.0.2";
+  src = fetchurl {
+    url = "mirror://sourceforge/avf/${version}/${name}.tar.bz2";
+    sha1 = "e4f8377ea2565c1ac59f7b66893905b778ddf849";
+  };
+
+  buildInputs = [ pkgconfig fuse xz ];
+
+  configureFlags = [
+    "--enable-library"
+    "--enable-fuse"
+    "--disable-static"
+  ];
+
+  meta = {
+    homepage = http://avf.sourceforge.net/;
+    description = "Virtual filesystem that allows browsing of compressed files";
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cb0a4596bc5..bffa3a8fc96b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -522,6 +522,8 @@ let
 
   attic = callPackage ../tools/backup/attic { };
 
+  avfs = callPackage ../tools/filesystems/avfs { };
+
   awscli = callPackage ../tools/admin/awscli { };
 
   ec2_api_tools = callPackage ../tools/virtualization/ec2-api-tools { };
