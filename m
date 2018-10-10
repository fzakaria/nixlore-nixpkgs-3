From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualbox-demo: Reduce baseImageSize
Date: Wed, 10 Oct 2018 09:54:03 +0000
Message-ID: <48149.patch.115735b2b1f8@nixpkgs.nixlore.dev>
In-Reply-To: <48149@nixpkgs.nixlore.dev>
References: <48149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48149/commits/115735b2b1f846f64ac55637df757624637d3d06
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/virtualbox-demo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/virtualbox-demo.nix b/nixos/modules/installer/virtualbox-demo.nix
index 8ca3592f3800..5b7b7d2d11e4 100644
--- a/nixos/modules/installer/virtualbox-demo.nix
+++ b/nixos/modules/installer/virtualbox-demo.nix
@@ -9,6 +9,7 @@ with lib;
       ../profiles/demo.nix
       ../profiles/clone-config.nix
     ];
+  virtualbox.baseImageSize = 10 * 1024; # 10G
 
   # FIXME: UUID detection is currently broken
   boot.loader.grub.fsIdentifier = "provided";
