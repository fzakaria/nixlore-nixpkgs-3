From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/55] vms module: make persisted work
Date: Sat, 10 Feb 2018 22:15:03 +0000
Message-ID: <34823.patch.e6d244dde7a7@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/e6d244dde7a7d1d24899c554e37566447a1bbb31
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 1ff328da3b27..de4efe3dc04e 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -80,6 +80,10 @@ let
         };
       };
     };
+
+    config = {
+      shared = genAttrs config.persistent (n: "${cfg.persistPath}/${name}${n}");
+    };
   };
 
   extraConfig = name: {
@@ -314,11 +318,5 @@ in
           ip6 = [ cfg.ip6 ];
         };
       };
-
-    /* TODO: make this not infinitely recurse
-    vms.machines = mapAttrs' (name: value: nameValuePair name
-      { shared = genAttrs (n: "${cfg.persistPath}${n}") value.persistent;
-      }) cfg.machines;
-    */
   };
 }
