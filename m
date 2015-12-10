From: "Nicole Angel" <nikki@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub: fix typo in variable name (trivial)
Date: Thu, 10 Dec 2015 19:23:22 +0000
Message-ID: <11611.patch.c840974c2466@nixpkgs.nixlore.dev>
In-Reply-To: <11611@nixpkgs.nixlore.dev>
References: <11611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11611/commits/c840974c2466288b49e5ad73599f497e6465ffd4
X-GitHub-Login: anicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/grub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 5f09e937537f..87dbbd7cd51f 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -470,7 +470,7 @@ in
       ] ++ flip concatMap cfg.mirroredBoots (args: [
         {
           assertion = args.devices != [ ];
-          message = "A boot path cannot have an empty devices string in ${arg.path}";
+          message = "A boot path cannot have an empty devices string in ${args.path}";
         }
         {
           assertion = hasPrefix "/" args.path;
