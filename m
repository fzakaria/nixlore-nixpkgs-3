From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add exfat-utils 1.1.1: free exFAT file system utilities
Date: Mon, 26 Jan 2015 03:25:50 +0000
Message-ID: <5973.patch.65c21a71bbe2@nixpkgs.nixlore.dev>
In-Reply-To: <5973@nixpkgs.nixlore.dev>
References: <5973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5973/commits/65c21a71bbe293032e059cdc263e9c05b513449f
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/filesystems/exfat-utils/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/filesystems/exfat-utils/default.nix

diff --git a/pkgs/tools/filesystems/exfat-utils/default.nix b/pkgs/tools/filesystems/exfat-utils/default.nix
new file mode 100644
index 000000000000..a767ba36b3fa
--- /dev/null
+++ b/pkgs/tools/filesystems/exfat-utils/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, scons }:
+
+let version = "1.1.1"; in
+stdenv.mkDerivation rec {
+  name = "exfat-utils-${version}";
+
+  src = fetchurl {
+    sha256 = "0ck2snhlhp965bb9a4y1g2lpl979sw1yznm79wbavyv174458i66";
+    url = "https://docs.google.com/uc?export=download&id=0B7CLI-REKbE3UzNtSkRvdHBpdjQ";
+    name = "${name}.tar.gz";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Free exFAT file system utilities";
+    longDescription = ''
+      Full-featured exFAT file system implementation for GNU/Linux and other
+      Unix-like systems.
+    '';
+    homepage = https://code.google.com/p/exfat;
+    license = with licenses; gpl2Plus;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+
+  buildInputs = [ scons ];
+
+  buildPhase = ''
+    export CCFLAGS="-std=c99"
+    mkdir -pv $out/sbin
+    scons DESTDIR=$out/sbin install
+  '';
+
+  installPhase = ":";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1825f32f60ae..50eda328a1b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1153,6 +1153,8 @@ let
 
   exercism = callPackage ../development/tools/exercism { };
 
+  exfat-utils = callPackage ../tools/filesystems/exfat-utils { };
+
   exif = callPackage ../tools/graphics/exif { };
 
   exiftags = callPackage ../tools/graphics/exiftags { };
