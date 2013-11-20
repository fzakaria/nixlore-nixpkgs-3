From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] Allow overrides to work for unit options
Date: Wed, 20 Nov 2013 15:47:53 +0000
Message-ID: <1250.patch.8951be2d805c@nixpkgs.nixlore.dev>
In-Reply-To: <1250@nixpkgs.nixlore.dev>
References: <1250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1250/commits/8951be2d805cfb03b98900530a0bdb64146111a0
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-unit-options.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index d30a80a6f06f..4eb3f1a43a65 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -17,11 +17,13 @@ let
   unitOption = mkOptionType {
     name = "systemd option";
     merge = loc: defs:
-      let defs' = getValues defs;
+      let
+        defs' = filterOverrides defs;
+        defs'' = getValues defs';
       in
-        if isList (head defs')
-        then concatLists defs'
-        else mergeOneOption loc defs;
+        if isList (head defs'')
+        then concatLists defs''
+        else mergeOneOption loc defs';
   };
 
 in rec {
