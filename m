From: "Sean Haugh" <sean@lfo.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse: allow user configuration of fuse.conf
Date: Sun, 30 Dec 2018 11:55:30 +0000
Message-ID: <53074.patch.e24940dbfe1c@nixpkgs.nixlore.dev>
In-Reply-To: <53074@nixpkgs.nixlore.dev>
References: <53074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53074/commits/e24940dbfe1c845341c1459a7598030b27529b3b
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fuse/common.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 15470479a3a2..8a6a67d29f4c 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -5,6 +5,8 @@
 , meson, ninja, pkgconfig
 , autoreconfHook
 , python3Packages, which
+, userAllowOther ? false
+, mountMax ? null
 }:
 
 let
@@ -73,7 +75,11 @@ in stdenv.mkDerivation rec {
   '' else ''
     cp ${fusePackages.fuse_3.common}/etc/fuse.conf etc/fuse.conf
     cp ${fusePackages.fuse_3.common}/etc/udev/rules.d/99-fuse.rules etc/udev/rules.d/99-fuse.rules
-  '');
+  '') + stdenv.lib.optionalString userAllowOther ''
+    sed -e 's@#user_allow_other@user_allow_other@' -i $out/etc/fuse.conf
+  '' + stdenv.lib.optionalString (mountMax != null) ''
+    sed -e 's@#mount_max = 1000@mount_max = ${mountMax}@' -i $out/etc/fuse.conf
+  '';
 
   enableParallelBuilding = true;
 
