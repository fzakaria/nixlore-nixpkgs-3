From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix system.maxClosureSize example
Date: Fri, 11 Oct 2019 14:52:13 +0000
Message-ID: <70981.patch.84f7e76e8eed@nixpkgs.nixlore.dev>
In-Reply-To: <70981@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981/commits/84f7e76e8eeda2ac1c4a79e0325e00e7ef0e48bd
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 0c4b672d5796..8ecb5b66229e 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -423,7 +423,7 @@ in
 
     system.maxClosureSize = mkOption {
       default = null;
-      example = "-dev$";
+      example = 512 * 1024 * 1024;
       type = types.nullOr types.int;
       description = ''
         The maximum size of the system closure in bytes (computed as the sum of
