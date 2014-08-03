From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use mkDefault on NIX_PATH to make it easier to override
Date: Sun, 03 Aug 2014 15:41:08 +0000
Message-ID: <3444.patch.c03af68b7277@nixpkgs.nixlore.dev>
In-Reply-To: <3444@nixpkgs.nixlore.dev>
References: <3444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3444/commits/c03af68b72778ecd67d724c0ebfcaea71843e9d5
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 80c3e83fe812..081abc9c665b 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -24,7 +24,7 @@ in
       };
 
     environment.sessionVariables =
-      { NIX_PATH =
+      { NIX_PATH = mkDefault
           [ "/nix/var/nix/profiles/per-user/root/channels/nixos"
             "nixpkgs=/etc/nixos/nixpkgs"
             "nixos-config=/etc/nixos/configuration.nix"
