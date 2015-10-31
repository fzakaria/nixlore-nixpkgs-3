From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] Make EBS volumes much smaller
Date: Sat, 31 Oct 2015 13:01:25 +0000
Message-ID: <10748.patch.323b0e77c76c@nixpkgs.nixlore.dev>
In-Reply-To: <10748@nixpkgs.nixlore.dev>
References: <10748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10748/commits/323b0e77c76c13aab2530af673c7c16c2c9b773f
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since they're resized on first boot anyway, they don't need to be big.

(cherry picked from commit ab0ddac8f97cc7e05fe2e9376a47ddb3e6db3554)
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index fbc1e700110d..ef8646c66d1e 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -12,7 +12,7 @@ with lib;
   system.build.amazonImage = import ../../../lib/make-disk-image.nix {
     inherit pkgs lib config;
     partitioned = config.ec2.hvm;
-    diskSize = 8192;
+    diskSize = if config.ec2.hvm then 2048 else 8192;
     configFile = pkgs.writeText "configuration.nix"
       ''
         {
