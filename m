From: "Stijn DW" <sdewacht@skynet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add fuse-7z-ng package
Date: Sat, 06 Jun 2015 21:57:49 +0000
Message-ID: <8203.patch.719023e78174@nixpkgs.nixlore.dev>
In-Reply-To: <8203@nixpkgs.nixlore.dev>
References: <8203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8203/commits/719023e78174dd6baff61cc08bd844199a632156
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fuse-7z-ng/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/os-specific/linux/fuse-7z-ng/default.nix

diff --git a/pkgs/os-specific/linux/fuse-7z-ng/default.nix b/pkgs/os-specific/linux/fuse-7z-ng/default.nix
new file mode 100644
index 000000000000..04670e66cd41
--- /dev/null
+++ b/pkgs/os-specific/linux/fuse-7z-ng/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, pkgconfig, autoreconfHook, fuse, p7zip, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "fuse-7z-ng";
+
+  src = fetchgit {
+    url = "https://github.com/kedazo/fuse-7z-ng.git";
+    rev = "eb5efb1f30";
+    sha256 = "d4e017e4521f7ef98c7ebf6041c0db1092f68ab9ea70be475f1d3a44f28ffe6c";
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
+    description = "Mount archive formats using fuse and p7zip.";
+    longDescription = ''
+    fuse-7z-ng is a FUSE file system that uses the p7zip
+    library to access all archive formats supported by 7-zip.
+
+    This project is a fork of fuse-7z ( https://gitorious.org/fuse-7z/fuse-7z ).
+    '';
+    homepage = https://github.com/kedazo/fuse-7z-ng;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a8c23372367..83fae1b26dd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1491,6 +1491,8 @@ let
 
   fuse_zip = callPackage ../tools/filesystems/fuse-zip { };
 
+  fuse-7z-ng = callPackage ../os-specific/linux/fuse-7z-ng { };
+
   fuse_exfat = callPackage ../tools/filesystems/fuse-exfat { };
 
   dos2unix = callPackage ../tools/text/dos2unix { };
