From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: Avoid patchShebangs in the darwin build
Date: Tue, 26 Dec 2017 20:01:09 +0000
Message-ID: <33084.patch.53405eb40f60@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084/commits/53405eb40f601676bdfd606eeefe8b6a24860884
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that libvirt did not build on darwin. Tracked the problem down to the
call to "patchShebangs" in the hook "preConfigure".
---
 pkgs/development/libraries/libvirt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 2dbf80e71f77..b333dd0d617e 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation rec {
     # do not use "''${qemu_kvm}/bin/qemu-kvm" to avoid bound VMs to particular qemu derivations
     substituteInPlace src/lxc/lxc_conf.c \
       --replace 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
-  '' + ''
+  ''
+  # "patchShebangs" causes issues in the Darwin build.
+  # See https://github.com/NixOS/nixpkgs/pull/33084 regarding details.
+  + optionalString (! stdenv.isDarwin) ''
     PATH=${dnsmasq}/bin:$PATH
     patchShebangs . # fixes /usr/bin/python references
   '';
