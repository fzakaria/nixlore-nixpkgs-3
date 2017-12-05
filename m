From: "Pierre-Etienne Meunier" <pierre-etienne.meunier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add optional MathJax support
Date: Tue, 05 Dec 2017 11:10:14 +0000
Message-ID: <32338.patch.9e1131f441a6@nixpkgs.nixlore.dev>
In-Reply-To: <32338@nixpkgs.nixlore.dev>
References: <32338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32338/commits/9e1131f441a67271964c4c2d031386f495432c32
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems Gollum doesn't have a MathJax option in its config file, so this does the job.
---
 nixos/modules/services/misc/gollum.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index 81fb024f9094..a6ed0be2f364 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -32,6 +32,12 @@ in
       description = "Content of the configuration file";
     };
 
+    mathjax = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable support for math rendering using MathJax";
+    };
+
     branch = mkOption {
       type = types.str;
       default = "master";
@@ -84,6 +90,7 @@ in
             --host ${cfg.address} \
             --config ${builtins.toFile "gollum-config.rb" cfg.extraConfig} \
             --ref ${cfg.branch} \
+            ${optionalString cfg.mathjax "--mathjax"} \
             ${cfg.stateDir}
         '';
       };
