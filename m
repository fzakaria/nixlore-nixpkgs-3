From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] swapspace: v1.17
Date: Mon, 18 May 2020 21:47:04 +0000
Message-ID: <88093.patch.5c0afccc3d24@nixpkgs.nixlore.dev>
In-Reply-To: <88093@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093/commits/5c0afccc3d24e0805030c46d398d3e937669d3ff
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/swapspace/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
index b42dc6401727..890021c277cf 100644
--- a/pkgs/os-specific/linux/swapspace/default.nix
+++ b/pkgs/os-specific/linux/swapspace/default.nix
@@ -1,22 +1,20 @@
-{ stdenv, fetchgit, autoconf, automake, utillinux, btrfs-progs }:
+{ stdenv, fetchgit, autoconf, automake, utillinux }:
 
 stdenv.mkDerivation rec {
-  version = "1.16.1";
+  version = "1.17";
   name = "swapspace-${version}";
 
   src = fetchgit {
     url = "https://github.com/Tookmund/Swapspace.git";
     rev = "refs/tags/v${version}";
-    sha256 = "1hbxaq05zdfhw5c8lypnl1qvh7n9ng0nawlizs9g6l77z8sn0ji8";
+    sha256 = "06xvmyy1fp94h00k9nn929j00ca3w12fiz07wf9az6srxa8i4ndz";
     fetchSubmodules = false;
   };
 
-  # TODO patch runcommands to include path to mkswap, swapon/off, btrfs (optional)
   patchPhase = ''
     sed -e 's@"mkswap"@"${utillinux}/bin/mkswap"@' \
       -e 's@"/sbin/swapon"@"${utillinux}/bin/swapon"@' \
       -e 's@"/sbin/swapoff"@"${utillinux}/bin/swapoff"@' \
-      -e 's@"btrfs"@"${btrfs-progs}/bin/btrfs"@' \
       -i src/support.c src/swaps.c
   '';
 
@@ -31,7 +29,7 @@ stdenv.mkDerivation rec {
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
-    homepage = "https://github.com/Tookmund/Swapspace/tree/v1.16.1";
+    homepage = "https://github.com/Tookmund/Swapspace";
     description =
       "Dynamically add and remove swapfiles based on memory pressure";
     license = licenses.gpl3;
