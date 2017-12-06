From: "Pierre-Etienne Meunier" <pierre-etienne.meunier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] optionalString instead of if
Date: Wed, 06 Dec 2017 05:53:51 +0000
Message-ID: <32373.patch.9b2e567da5f9@nixpkgs.nixlore.dev>
In-Reply-To: <32373@nixpkgs.nixlore.dev>
References: <32373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32373/commits/9b2e567da5f9f0ed99484ded8e895f9fbb7f9b9b
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gollum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index 033022ba3880..c50f68b973a9 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -104,7 +104,7 @@ in
             --ref ${cfg.branch} \
             ${optionalString cfg.mathjax "--mathjax"} \
             ${optionalString cfg.emoji "--emoji"} \
-            ${if cfg.allowUploads != null then "--allow-uploads ${cfg.allowUploads}" else ""} \
+            ${optionalString cfg.allowUploads "--allow-uploads ${cfg.allowUploads}"} \
             ${cfg.stateDir}
         '';
       };
