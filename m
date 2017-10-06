From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Do not backup old config files.
Date: Fri, 06 Oct 2017 09:25:57 +0000
Message-ID: <30155.patch.af2cb2f45d60@nixpkgs.nixlore.dev>
In-Reply-To: <30155@nixpkgs.nixlore.dev>
References: <30155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30155/commits/af2cb2f45d601a5a83d374a38e84cb5ae1305a57
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be little need for backups if mutable becomes a voluntary opt-out.
---
 nixos/modules/services/networking/znc.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
index 89e6ceb7a37e..68db10f950f0 100644
--- a/nixos/modules/services/networking/znc.nix
+++ b/nixos/modules/services/networking/znc.nix
@@ -379,8 +379,7 @@ in
         # If mutable, regenerate conf file every time.
         ${optionalString (!cfg.mutable) ''
           ${pkgs.coreutils}/bin/echo "znc is set to be system-managed. Now deleting old znc.conf file to be regenerated."
-          ${pkgs.coreutils}/bin/echo "You can still recover you old config from '${cfg.dataDir}/configs/znc.conf.bak'."
-          ${pkgs.coreutils}/bin/mv ${cfg.dataDir}/configs/znc.conf{,.bak}
+          ${pkgs.coreutils}/bin/rm ${cfg.dataDir}/configs/znc.conf
         ''}
 
         # Ensure essential files exist.
