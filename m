From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] babeld module: separate default options by space
Date: Fri, 10 Nov 2017 10:57:00 +0000
Message-ID: <31477.patch.236a7c54524b@nixpkgs.nixlore.dev>
In-Reply-To: <31477@nixpkgs.nixlore.dev>
References: <31477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31477/commits/236a7c54524b89adcf6334d6f87689cfc162fdbc
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous version multiple default values would generate an
invalid babeld config file since all options would be concatenated
without any separator.
---
 nixos/modules/services/networking/babeld.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
index dd76bac9df76..296de058cd97 100644
--- a/nixos/modules/services/networking/babeld.nix
+++ b/nixos/modules/services/networking/babeld.nix
@@ -7,7 +7,7 @@ let
   cfg = config.services.babeld;
 
   paramsString = params:
-    concatMapStringsSep "" (name: "${name} ${boolToString (getAttr name params)}")
+    concatMapStringsSep " " (name: "${name} ${boolToString (getAttr name params)}")
                    (attrNames params);
 
   interfaceConfig = name:
