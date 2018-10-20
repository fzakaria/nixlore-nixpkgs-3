From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/znc: Fix confOptions.extraZncConf being applied to wrong section
Date: Sat, 20 Oct 2018 18:39:46 +0000
Message-ID: <48756.patch.039fc37f9c7e@nixpkgs.nixlore.dev>
In-Reply-To: <48756@nixpkgs.nixlore.dev>
References: <48756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48756/commits/039fc37f9c7eac5d7f648b7fa21227726cb39319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug was introduced in https://github.com/NixOS/nixpkgs/pull/41467
---
 nixos/modules/services/networking/znc/options.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc/options.nix b/nixos/modules/services/networking/znc/options.nix
index 505ebb3bf0ad..29d16e20318b 100644
--- a/nixos/modules/services/networking/znc/options.nix
+++ b/nixos/modules/services/networking/znc/options.nix
@@ -254,8 +254,9 @@ in
             listToAttrs (map (n: nameValuePair "#${n}" (mkDefault {})) net.channels);
           extraConfig = if net.extraConf == "" then mkDefault null else net.extraConf;
         }) c.networks;
-        extraConfig = [ c.passBlock ] ++ optional (c.extraZncConf != "") c.extraZncConf;
+        extraConfig = [ c.passBlock ];
       };
+      extraConfig = optional (c.extraZncConf != "") c.extraZncConf;
     };
   };
 
