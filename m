From: "Edward Amsden" <edward.amsden@plowtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] digital-ocean-image: add assertions about setting root password and ssh keys when users.mutableUsers is disabled
Date: Thu, 28 Mar 2019 00:53:34 +0000
Message-ID: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464/commits/1b3f6f5facc5ecaa40aede196be20e8be931bb4a
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/digital-ocean-config.nix    | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
index f375286d00cf..df7f6c795ddd 100644
--- a/nixos/modules/virtualisation/digital-ocean-config.nix
+++ b/nixos/modules/virtualisation/digital-ocean-config.nix
@@ -29,7 +29,7 @@ with lib;
     let
       cfg = config.virtualisation.digitalOcean;
       hostName = config.networking.hostName;
-    in {
+    in mkMerge [{
       fileSystems."/" = {
         device = "/dev/disk/by-label/nixos";
         autoResize = true;
@@ -147,7 +147,21 @@ with lib;
         };
       };
 
-    };
+    }
+    /* Give nice error messages if a user tries to turn off mutable users and enable
+     * root password or SSH key fetching from Digital Ocean
+     */
+    (mkIf (! config.users.mutableUsers)
+     { virtualisation.digitalOcean.setRootPassword = mkDefault false;
+       virtualisation.digitalOcean.setSshKeys = mkDefault false;
+       assertions =
+       [ { assertion = !cfg.setRootPassword;
+           message = "Cannot set root password from Digital Ocean if users.mutableUsers is disabled.";
+         }
+         { assertion = !cfg.setSshKeys;
+           message = "Cannot set root SSH keys from Digital Ocean if users.mutableUsers is disabled.";
+         }];})
+  ];
   meta.maintainers = with maintainers; [ arianvp eamsden ];
 }
 
