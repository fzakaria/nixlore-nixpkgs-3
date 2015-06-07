From: "Stijn DW" <sdewacht@skynet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add fuse-7z-ng package
Date: Sun, 07 Jun 2015 08:47:28 +0000
Message-ID: <8207.patch.086d15bf3dd4@nixpkgs.nixlore.dev>
In-Reply-To: <8207@nixpkgs.nixlore.dev>
References: <8207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8207/commits/086d15bf3dd431b8be7742f824440a63c4fd6434
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/fuse-7z-ng/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/filesystems/fuse-7z-ng/default.nix

diff --git a/pkgs/tools/filesystems/fuse-7z-ng/default.nix b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
new file mode 100644
index 000000000000..85998e176804
--- /dev/null
+++ b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, fuse, p7zip, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "fuse-7z-ng";
+
+  src = fetchFromGitHub {
+    owner = "kedazo";
+    repo = "fuse-7z-ng";
+    rev = "eb5efb1f30";
+    sha256 = "17v1gcmg5q661b047zxjar735i4d3508dimw1x3z1pk4d1zjhp3x";
+  };
+
+  buildInputs = [ autoreconfHook pkgconfig fuse makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/fuse-7z-ng  \
+      --prefix LD_LIBRARY_PATH : ${p7zip}/lib/p7zip
+  '';
+
+  meta = {
+    description = "Mount archive formats using fuse and p7zip";
+    longDescription = ''
+    fuse-7z-ng is a FUSE file system that uses the p7zip
+    library to access all archive formats supported by 7-zip.
+
+    This project is a fork of fuse-7z ( https://gitorious.org/fuse-7z/fuse-7z ).
+    '';
+    homepage = https://github.com/kedazo/fuse-7z-ng/;
+    license = stdenv.lib.licenses.gpl3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd04e23e6ad4..3347fb042ca2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1526,6 +1526,8 @@ let
   fuseiso = callPackage ../tools/filesystems/fuseiso { };
 
   fuse_zip = callPackage ../tools/filesystems/fuse-zip { };
+  
+  fuse-7z-ng = callPackage ../tools/filesystems/fuse-7z-ng { };
 
   exfat = callPackage ../tools/filesystems/exfat { };
 
