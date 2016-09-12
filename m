From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nix-ssh-serve module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:53:53 +0000
Message-ID: <18526.patch.a42fa6101340@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/a42fa610134016f69c10026f14759c7a9ac5f2ad
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-ssh-serve.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
index 66148431709f..f9982d5f2e9f 100644
--- a/nixos/modules/services/misc/nix-ssh-serve.nix
+++ b/nixos/modules/services/misc/nix-ssh-serve.nix
@@ -7,11 +7,7 @@ with lib;
 
     nix.sshServe = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable serving the Nix store as a binary cache via SSH.";
-      };
+      enable = mkEnableOption "serving the Nix store as a binary cache via SSH";
 
       keys = mkOption {
         type = types.listOf types.str;
