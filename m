From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: Do not overwrite existing config files
Date: Sat, 12 Dec 2015 14:48:35 +0000
Message-ID: <11658.patch.ad01e6fdf42c@nixpkgs.nixlore.dev>
In-Reply-To: <11658@nixpkgs.nixlore.dev>
References: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658/commits/ad01e6fdf42c502e3ed072b996547fa0b2b2a481
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User might have changed configuration files kept currently in /etc/.
This commit ensures the existing files are not overwritten
---
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 16aedbbb185d..e6efe8a697de 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -133,7 +133,7 @@ in
                 libvirt/nwfilter/*.xml );
             do
                 mkdir -p /etc/$(dirname $i) -m 755
-                cp -fpd ${pkgs.libvirt}/etc/$i /etc/$i
+                cp -npd ${pkgs.libvirt}/etc/$i /etc/$i
             done
 
             # libvirtd puts the full path of the emulator binary in the machine
