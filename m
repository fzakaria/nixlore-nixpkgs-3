From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netboot: Remove redundant setting
Date: Mon, 20 Aug 2018 20:52:33 +0000
Message-ID: <45405.patch.85cbf2e6e767@nixpkgs.nixlore.dev>
In-Reply-To: <45405@nixpkgs.nixlore.dev>
References: <45405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45405/commits/85cbf2e6e76706fc7c786d3a52fcf6240dd0310e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth tells me that is the default for `system.boot.loader.kernelFile` anyways.
---
 nixos/modules/installer/netboot/netboot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index a2c8e26f62c2..ea640173c6dd 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -28,7 +28,6 @@ with lib;
       ++ (if pkgs.stdenv.system == "aarch64-linux"
           then []
           else [ pkgs.grub2 pkgs.syslinux ]);
-    system.boot.loader.kernelFile = pkgs.stdenv.hostPlatform.platform.kernelTarget;
 
     fileSystems."/" =
       { fsType = "tmpfs";
