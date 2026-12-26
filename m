From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/81] libvirt: use --replace-fail in postPatch / preConfigure
Date: Sat, 26 Dec 2026 17:02:14 +0000
Message-ID: <607698.patch.e1231a07f082@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/e1231a07f08220d29f5d1f9477cf26855a79a0d9
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 5840f2db2906..68845e0172e5 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -268,15 +268,15 @@ stdenv.mkDerivation rec {
       # the path to qemu-kvm will be stored in VM's .xml and .save files
       # do not use "''${qemu_kvm}/bin/qemu-kvm" to avoid bound VMs to particular qemu derivations
       substituteInPlace src/lxc/lxc_conf.c \
-        --replace 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
+        --replace-fail 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
 
       substituteInPlace build-aux/meson.build \
-        --replace "gsed" "sed" \
-        --replace "gmake" "make" \
-        --replace "ggrep" "grep"
+        --replace-fail "gsed" "sed" \
+        --replace-fail "gmake" "make" \
+        --replace-fail "ggrep" "grep"
 
       substituteInPlace src/util/virpci.c \
-         --replace '/lib/modules' '${
+         --replace-fail '/lib/modules' '${
            if isLinux then "/run/booted-system/kernel-modules" else ""
          }/lib/modules'
 
