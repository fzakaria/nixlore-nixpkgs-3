From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Add exfat-utils 1.1.1: free exFAT file system utilities
Date: Wed, 28 Jan 2015 07:43:15 +0000
Message-ID: <6017.patch.9cd61d21439a@nixpkgs.nixlore.dev>
In-Reply-To: <6017@nixpkgs.nixlore.dev>
References: <6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6017/commits/9cd61d21439a7077c161ef2270bd3768788f7ca1
X-GitHub-Login: paholg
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
index 99a8014e7355..665e63f0a95c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1157,6 +1157,8 @@ let
 
   exercism = callPackage ../development/tools/exercism { };
 
+  exfat-utils = callPackage ../tools/filesystems/exfat-utils { };
+
   exif = callPackage ../tools/graphics/exif { };
 
   exiftags = callPackage ../tools/graphics/exiftags { };
