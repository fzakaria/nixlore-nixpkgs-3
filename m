From: "Pierre-Etienne Meunier" <pierre-etienne.meunier@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fixing a typo
Date: Wed, 06 Dec 2017 05:53:50 +0000
Message-ID: <32373.patch.a05dddc8c5c6@nixpkgs.nixlore.dev>
In-Reply-To: <32373@nixpkgs.nixlore.dev>
References: <32373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32373/commits/a05dddc8c5c6a76574986e8979a9c95d92f75613
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gollum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index 8466a30e6306..033022ba3880 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -104,7 +104,7 @@ in
             --ref ${cfg.branch} \
             ${optionalString cfg.mathjax "--mathjax"} \
             ${optionalString cfg.emoji "--emoji"} \
-            ${if cfg.enableUploads != null then "--enable-uploads ${cfg.enableUploads}" else ""} \
+            ${if cfg.allowUploads != null then "--allow-uploads ${cfg.allowUploads}" else ""} \
             ${cfg.stateDir}
         '';
       };
