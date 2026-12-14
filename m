From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus/virtual-machine: drop qemuImage stub
Date: Mon, 14 Dec 2026 15:26:41 +0000
Message-ID: <602364.patch.6f3f66bea9ba@nixpkgs.nixlore.dev>
In-Reply-To: <602364@nixpkgs.nixlore.dev>
References: <602364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602364/commits/6f3f66bea9ba55da4de71c760ced5ac1d6cbd0cd
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus-virtual-machine.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index 19a5cef45b87..51dd17ac62be 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -22,11 +22,6 @@ in
     ../profiles/qemu-guest.nix
   ];
 
-  options.system.build.qemuImage = lib.mkOption {
-    default = null;
-    description = "dummy option for backwards compatibilty. Use `system.build.repartImage` instead.";
-  }; # Added 2026-11-26
-
   config = {
     system.build.repartImage = config.image.repart.image.overrideAttrs (previousAttrs: {
       nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.qemu-utils ];
