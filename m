From: "Edward Amsden" <edward.amsden@plowtech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] digital-ocean-image: use modulesPath in default configuration file
Date: Thu, 28 Mar 2019 00:53:30 +0000
Message-ID: <58464.patch.4f7d28654df9@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464/commits/4f7d28654df90dc321b42d45925da954156635e7
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/digital-ocean-image.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
index abf4f77c653d..5caa27717978 100644
--- a/nixos/modules/virtualisation/digital-ocean-image.nix
+++ b/nixos/modules/virtualisation/digital-ocean-image.nix
@@ -4,10 +4,10 @@ with lib;
 let
   cfg = config.virtualisation.digitalOceanImage;
   defaultConfigFile = pkgs.writeText "configuration.nix" ''
-    { ... }:
+    { modulesPath, ... }:
     {
       imports = [
-        <nixpkgs/nixos/modules/virtualisation/digital-ocean-image.nix>
+        (modulesPath + "/virtualisation/digital-ocean-config.nix")
       ];
     }
   '';
@@ -32,7 +32,7 @@ in
         A path to a configuration file which will be placed at `/etc/nixos/configuration.nix`
         and be used when switching to a new configuration.
         If set to `null`, a default configuration is used, where the only import is
-        `<nixpkgs/nixos/modules/virtualisation/digital-ocean-image.nix>`.
+        `(modulesPath + "/virtualisation/digital-ocean-config.nix")`.
       '';
     };
   };
