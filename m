From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fix issue caused by retab
Date: Thu, 19 Jun 2014 20:45:55 +0000
Message-ID: <3021.patch.c0c30371b6b3@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/c0c30371b6b327baaf00ad26c1686d5b7c791fa2
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index e652a397a9f4..10263e2749a0 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -312,6 +312,7 @@ in
 
       restartIfChanged = false;
       reloadIfChanged = true;
+	  restartTriggers = [ cfg.path ];
 
       # TODO: If the network configuration has changed, then trigger a full reboot of the
       # container to setup the new interfaces, otherwise just rebuild the config
@@ -333,7 +334,9 @@ in
     # container so that container@.target can get the container
     # configuration.
     environment.etc = mapAttrs' (name: cfg: nameValuePair "containers/${name}.conf" { 
-      text = ''SYSTEM_PATH=${cfg.path}'' 
+      text = ''
+	  SYSTEM_PATH=${cfg.path}
+	  '' 
         + (optionalString ( cfg.privateNetwork 
                          || cfg.localAddress!=null
                          || cfg.hostAddress!=null
