From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: bump mkOptionDefault priority to 1500
Date: Sun, 17 Jun 2018 20:30:20 +0000
Message-ID: <42138.patch.441796cb16e0@nixpkgs.nixlore.dev>
In-Reply-To: <42138@nixpkgs.nixlore.dev>
References: <42138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42138/commits/441796cb16e0b97c0ddcf947c6c90d86c1118b3f
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 8baae4917053..8339d4b545ef 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -493,7 +493,7 @@ rec {
       inherit priority content;
     };
 
-  mkOptionDefault = mkOverride 1001; # priority of option defaults
+  mkOptionDefault = mkOverride 1500; # priority of option defaults
   mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
   mkForce = mkOverride 50;
   mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
