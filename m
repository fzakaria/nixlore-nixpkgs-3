From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/sabnzbd: allow unrar on all test nodes
Date: Mon, 21 Dec 2026 19:37:13 +0000
Message-ID: <605668.patch.aecacca24a48@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/aecacca24a48fc48340ef81936012e783326d208
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193713.poLq5fD2uerqxBa6SKWK32HxhkA0WqEhs4UIc7hptSM@z>

Assisted-by: Codex, GPT-6.3-Astra medium
---
 nixos/tests/sabnzbd-module.nix | 4 +---
 nixos/tests/sabnzbd.nix        | 1 +
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index eb3dc751211e..7a0cbbae928c 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -53,9 +53,6 @@ let
           [[ $(curl $servers_url | jq .config.servers[0].priority) == 5 ]]
         '')
       ];
-
-      # unrar is unfree
-      nixpkgs.config.allowUnfreePackages = [ "unrar" ];
     };
 in
 {
@@ -63,6 +60,7 @@ in
   meta.maintainers = with lib.maintainers; [ jojosch ];
 
   node.pkgsReadOnly = false;
+  defaults.nixpkgs.config.allowUnfreePackages = [ "unrar" ];
 
   nodes.machine =
     { ... }:
diff --git a/nixos/tests/sabnzbd.nix b/nixos/tests/sabnzbd.nix
index 03aa4dc9e9f2..20966d69cb35 100644
--- a/nixos/tests/sabnzbd.nix
+++ b/nixos/tests/sabnzbd.nix
@@ -4,6 +4,7 @@
   meta.maintainers = with lib.maintainers; [ jojosch ];
 
   node.pkgsReadOnly = false;
+  defaults.nixpkgs.config.allowUnfreePackages = [ "unrar" ];
 
   nodes.machine =
     { lib, ... }:
