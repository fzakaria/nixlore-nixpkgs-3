From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/accountservice: Don't restart account-daemon on upgrades
Date: Sun, 02 Sep 2018 08:18:32 +0000
Message-ID: <45936.patch.c950a88f9ed1@nixpkgs.nixlore.dev>
In-Reply-To: <45936@nixpkgs.nixlore.dev>
References: <45936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45936/commits/c950a88f9ed1e5181ac7b0b0cc2be768bdb2744b
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If account-daemon restarts in a gnome3 session it totally breaks and
becomes unusable.
---
 nixos/modules/services/desktops/accountsservice.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
index 933b9da2c83c..0559ed68988c 100644
--- a/nixos/modules/services/desktops/accountsservice.nix
+++ b/nixos/modules/services/desktops/accountsservice.nix
@@ -40,6 +40,7 @@ with lib;
     systemd.packages = [ pkgs.accountsservice ];
 
     systemd.services.accounts-daemon = {
+      restartIfChanged = false;
 
       wantedBy = [ "graphical.target" ];
 
