From: "Pierre-Etienne Meunier" <pierre-etienne.meunier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Gollum: enable emoji and file uploads
Date: Wed, 06 Dec 2017 05:53:49 +0000
Message-ID: <32373.patch.35fd5c410f5a@nixpkgs.nixlore.dev>
In-Reply-To: <32373@nixpkgs.nixlore.dev>
References: <32373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32373/commits/35fd5c410f5aefc4e822df2400d04e4cb51d5965
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gollum.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index a6ed0be2f364..8466a30e6306 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -38,6 +38,18 @@ in
       description = "Enable support for math rendering using MathJax";
     };
 
+    allowUploads = mkOption {
+      type = types.nullOr (types.enum [ "dir" "page" ]);
+      default = null;
+      description = "Enable uploads of external files";
+    };
+
+    emoji = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Parse and interpret emoji tags";
+    };
+
     branch = mkOption {
       type = types.str;
       default = "master";
@@ -91,6 +103,8 @@ in
             --config ${builtins.toFile "gollum-config.rb" cfg.extraConfig} \
             --ref ${cfg.branch} \
             ${optionalString cfg.mathjax "--mathjax"} \
+            ${optionalString cfg.emoji "--emoji"} \
+            ${if cfg.enableUploads != null then "--enable-uploads ${cfg.enableUploads}" else ""} \
             ${cfg.stateDir}
         '';
       };
