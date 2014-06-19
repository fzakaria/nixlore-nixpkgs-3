From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fix comment
Date: Thu, 19 Jun 2014 20:45:54 +0000
Message-ID: <3021.patch.1d9a6de64437@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/1d9a6de644370b24153eeebf2e8d87b9b294e2ce
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 92c0a05bd004..e652a397a9f4 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -313,7 +313,7 @@ in
       restartIfChanged = false;
       reloadIfChanged = true;
 
-      # If the network configuration has changed, then trigger a reboot of the
+      # TODO: If the network configuration has changed, then trigger a full reboot of the
       # container to setup the new interfaces, otherwise just rebuild the config
       # within the container without restarting.
       serviceConfig.ExecReload = pkgs.writeScript "reload-container"
