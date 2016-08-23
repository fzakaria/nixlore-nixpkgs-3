From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox-image: fix config
Date: Tue, 23 Aug 2016 13:26:38 +0000
Message-ID: <17940.patch.4aa2d5a03649@nixpkgs.nixlore.dev>
In-Reply-To: <17940@nixpkgs.nixlore.dev>
References: <17940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17940/commits/4aa2d5a03649661e706df5cb9473792f3da78824
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index fab59b2525a5..38b6addce547 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -32,7 +32,7 @@ in {
       configFile = pkgs.writeText "configuration.nix"
         ''
           {
-            imports = [ <nixpkgs/nixos/modules/virtualisation/virtualbox-image.nix> ];
+            imports = [ <nixpkgs/nixos/modules/installer/virtualbox-demo.nix> ];
           }
         '';
 
