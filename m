From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/nsswitch: improve error message
Date: Tue, 05 May 2020 22:35:57 +0000
Message-ID: <87016.patch.23ba50611321@nixpkgs.nixlore.dev>
In-Reply-To: <87016@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016/commits/23ba50611321035e02f5bfc2f5f809600ccc2f7b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Show the config option triggering the assertion, so people don't
necessary lookup the nixpkgs source code.
---
 nixos/modules/config/nsswitch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 9d1b67d3bbf3..d19d35a48906 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -99,7 +99,7 @@ with lib;
         # If disabling nscd is really necessary, it's still possible to opt out
         # by forcing config.system.nssModules to [].
         assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
-        message = "Loading NSS modules from path ${config.system.nssModules.path} requires nscd being enabled.";
+        message = "Loading NSS modules from system.nssModules (${config.system.nssModules.path}), requires services.nscd.enable being set to true.";
       }
     ];
 
