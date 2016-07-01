From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/78] More fixing
Date: Fri, 01 Jul 2016 19:36:10 +0000
Message-ID: <16654.patch.48a0c5a3a728@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654/commits/48a0c5a3a728418286d4790491ed1bd9c4df9e7e
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/permissions-wrappers/default.nix | 1 -
 nixos/modules/tasks/network-interfaces.nix              | 2 --
 2 files changed, 3 deletions(-)

diff --git a/nixos/modules/security/permissions-wrappers/default.nix b/nixos/modules/security/permissions-wrappers/default.nix
index af8158aab920..14f9dadcb246 100644
--- a/nixos/modules/security/permissions-wrappers/default.nix
+++ b/nixos/modules/security/permissions-wrappers/default.nix
@@ -106,7 +106,6 @@ in
             source  = "${pkgs.iputils.out}/bin/ping";
             owner   = "nobody";
             group   = "nogroup";
-            setcap  = true;
             capabilities = "cap_net_raw+ep";
           }
         ];
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a69435ff5937..61519c6a3ce8 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -902,13 +902,11 @@ in
       [
         { program = "ping";
           source  = "${pkgs.iputils.out}/bin/ping";
-          setcap  = true;
           capabilities = "cap_net_raw+p";
         }
 
         { program = "ping6";
           source  = "${pkgs.iputils.out}/bin/ping6";
-          setcap  = true;
           capabilities = "cap_net_raw+p";
         }
       ]
