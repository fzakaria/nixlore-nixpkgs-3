From: "EntropyRoot" <280121182+EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cfssl: set default on ca and caKey options
Date: Tue, 22 Dec 2026 22:25:33 +0000
Message-ID: <606173.patch.a6a82baef252@nixpkgs.nixlore.dev>
In-Reply-To: <606173@nixpkgs.nixlore.dev>
References: <606173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606173/commits/a6a82baef252190234db2ed4ba6bd5e939d93a66
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the default values for services.cfssl.ca and services.cfssl.caKey
from config (guarded by lib.mkIf cfg.enable) directly onto their
lib.mkOption declarations so accessing them when the service is disabled
no longer fails with an undefined option error.

Also update defaultText on both options to reference
config.services.cfssl.dataDir instead of the private cfg binding, and
remove the unused file: prefix from caKey's defaultText so it matches
the actual default value.

Fixes #605208
---
 nixos/modules/services/security/cfssl.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
index 329002417a25..bde287b87479 100644
--- a/nixos/modules/services/security/cfssl.nix
+++ b/nixos/modules/services/security/cfssl.nix
@@ -40,13 +40,15 @@ in
     };
 
     ca = lib.mkOption {
-      defaultText = lib.literalExpression ''"''${cfg.dataDir}/ca.pem"'';
+      default = "${cfg.dataDir}/ca.pem";
+      defaultText = lib.literalExpression ''"''${config.services.cfssl.dataDir}/ca.pem"'';
       type = lib.types.str;
       description = "CA used to sign the new certificate -- accepts '[file:]fname' or 'env:varname'.";
     };
 
     caKey = lib.mkOption {
-      defaultText = lib.literalExpression ''"file:''${cfg.dataDir}/ca-key.pem"'';
+      default = "${cfg.dataDir}/ca-key.pem";
+      defaultText = lib.literalExpression ''"''${config.services.cfssl.dataDir}/ca-key.pem"'';
       type = lib.types.str;
       description = "CA private key -- accepts '[file:]fname' or 'env:varname'.";
     };
@@ -226,10 +228,5 @@ in
         })
       ];
     };
-
-    services.cfssl = {
-      ca = lib.mkDefault "${cfg.dataDir}/ca.pem";
-      caKey = lib.mkDefault "${cfg.dataDir}/ca-key.pem";
-    };
   };
 }
