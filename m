From: "Emily Ann Ediger" <dje4321@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] added suggestion to support both str and int
Date: Tue, 19 Jun 2018 06:15:08 +0000
Message-ID: <42211.patch.ac0136509ce7@nixpkgs.nixlore.dev>
In-Reply-To: <42211@nixpkgs.nixlore.dev>
References: <42211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42211/commits/ac0136509ce775b5d14bd2de0cf010f6c1bdc47e
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/grub.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index f1da2f41b5c1..42da65857221 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -386,7 +386,8 @@ in
 
       default = mkOption {
         default = "0";
-        type = types.str;
+        type = types.either types.int types.str;
+        apply = toString;
         description = ''
           Index of the default menu item to be booted.
         '';
