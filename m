From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove all uses of modulesPath.
Date: Wed, 13 May 2015 20:54:21 +0000
Message-ID: <7835.patch.828af5f1bf5a@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835/commits/828af5f1bf5a621db628585d690db98ec99872fe
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-base-config.nix | 4 ++--
 nixos/modules/installer/tools/tools.nix              | 2 +-
 nixos/modules/virtualisation/azure-config.nix        | 4 ++--
 nixos/modules/virtualisation/nova-config.nix         | 4 ++--
 nixos/tests/installer.nix                            | 2 +-
 5 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-base-config.nix b/nixos/maintainers/scripts/ec2/amazon-base-config.nix
index d23f15e828b2..c7de47351405 100644
--- a/nixos/maintainers/scripts/ec2/amazon-base-config.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-base-config.nix
@@ -1,5 +1,5 @@
-{ modulesPath, ...}:
+{ ... }:
 {
-  imports = [ "${modulesPath}/virtualisation/amazon-config.nix" ];
+  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-config.nix> ];
   services.journald.rateLimitBurst = 0;
 }
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 99a74b6d59ed..2a034aab9b60 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -1,7 +1,7 @@
 # This module generates nixos-install, nixos-rebuild,
 # nixos-generate-config, etc.
 
-{ config, pkgs, modulesPath, ... }:
+{ config, pkgs, ... }:
 
 let
 
diff --git a/nixos/modules/virtualisation/azure-config.nix b/nixos/modules/virtualisation/azure-config.nix
index 5c9f18ef52a5..57f0c71df124 100644
--- a/nixos/modules/virtualisation/azure-config.nix
+++ b/nixos/modules/virtualisation/azure-config.nix
@@ -1,5 +1,5 @@
-{ config, pkgs, modulesPath, ... }:
+{ config, pkgs, ... }:
 
 {
-  imports = [ "${modulesPath}/virtualisation/azure-image.nix" ];
+  imports = [ <nixpkgs/nixos/modules/virtualisation/azure-image.nix> ];
 }
diff --git a/nixos/modules/virtualisation/nova-config.nix b/nixos/modules/virtualisation/nova-config.nix
index f8239cdec519..598ed712a617 100644
--- a/nixos/modules/virtualisation/nova-config.nix
+++ b/nixos/modules/virtualisation/nova-config.nix
@@ -1,5 +1,5 @@
-{ config, pkgs, modulesPath, ... }:
+{ config, pkgs, ... }:
 
 {
-  imports = [ "${modulesPath}/virtualisation/nova-image.nix" ];
+  imports = [ <nixpkgs/nixos/modules/virtualisation/nova-image.nix> ];
 }
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 603dfbe224f9..5ab72f6aa896 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -48,7 +48,7 @@ let
                , extraConfig, readOnly ? true, forceGrubReinstallCount ? 0
                }:
     pkgs.writeText "configuration.nix" ''
-      { config, lib, pkgs, modulesPath, ... }:
+      { config, lib, pkgs, ... }:
 
       { imports =
           [ ./hardware-configuration.nix
