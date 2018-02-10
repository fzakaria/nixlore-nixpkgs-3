From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/55] vms module: remove chmod /tmp which seems not required
Date: Sat, 10 Feb 2018 22:15:01 +0000
Message-ID: <34823.patch.7cf70f6c35ba@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/7cf70f6c35ba207e7107b0d4455e0b09d59cd48c
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 69182515a39a..3e2de477b431 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -108,10 +108,6 @@ let
         mkdir -p $targetRoot/etc
         touch $targetRoot/etc/NIXOS
 
-        # Fix perms on /tmp
-        # TODO: why is this actually required?
-        chmod 1777 $targetRoot/tmp
-
         mkdir -p $targetRoot/boot
       '';
 
