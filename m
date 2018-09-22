From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-manual: Include all modules in documentation generation
Date: Sat, 22 Sep 2018 17:36:17 +0000
Message-ID: <47177.patch.1f6bf40f6c7b@nixpkgs.nixlore.dev>
In-Reply-To: <47177@nixpkgs.nixlore.dev>
References: <47177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47177/commits/1f6bf40f6c7b89fcba2e03022969172884d185b4
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously,  `man 5 configuration.nix` would only show
options of modules in the `baseModules` set, which
consists only of the list of modules in `nixos/modules/module-list.nix`

however, with this change, any extra module that is included
in your `configuration.nix` file by the means of

```
  imports = [ ./rootfs.nix ]
```

will also be included the generated documentation.

Example output:

```
OPTIONS
       You can use the following options in configuration.nix.

       arian.rootfs.device
           The device that contains the btrfs volume

           Type: string

           Declared by:
               /home/arian/Projects/nixos-stuff/computers/t430s/rootfs.nix

       boot.enableContainers
           Whether to enable support for nixos containers.

           Type: boolean

           Default: true

           Declared by:
               <nixpkgs/nixos/modules/virtualisation/containers.nix>
```

I found it useful for my machine to be self-documenting.  It also means
that if you import modules like `gce.nix` or `azure.nix` which aren't in
`module-list.nix`,  documentation is still generated for these modules

cc:  https://github.com/NixOS/nixpkgs/issues/11499

- [ ] I have no idea if this patch impacts the way the documentation for https://nixos.org/nixos
is generated. It might.  We should check this.

---
---
 nixos/modules/services/misc/nixos-manual.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nixos-manual.nix b/nixos/modules/services/misc/nixos-manual.nix
index 993b59590bb0..db0ad280ac23 100644
--- a/nixos/modules/services/misc/nixos-manual.nix
+++ b/nixos/modules/services/misc/nixos-manual.nix
@@ -3,12 +3,13 @@
 # of the virtual consoles.  The latter is useful for the installation
 # CD.
 
-{ config, lib, pkgs, baseModules, ... }:
+{ config, lib, pkgs, modules, baseModules, ... }:
 
 with lib;
 
 let
 
+  allModules = modules;
   cfg = config.services.nixosManual;
 
   /* For the purpose of generating docs, evaluate options with each derivation
@@ -23,7 +24,7 @@ let
     options =
       let
         scrubbedEval = evalModules {
-          modules = [ { nixpkgs.localSystem = config.nixpkgs.localSystem; } ] ++ baseModules;
+          modules = [ { nixpkgs.localSystem = config.nixpkgs.localSystem; } ] ++ baseModules ++ allModules;
           args = (config._module.args) // { modules = [ ]; };
           specialArgs = { pkgs = scrubDerivations "pkgs" pkgs; };
         };
