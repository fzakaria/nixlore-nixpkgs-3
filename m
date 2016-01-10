From: "Fabian Schmitthenner" <development@schmitthenner.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] move assertion implementation into assertions.nix (where declaration already is)
Date: Sun, 10 Jan 2016 20:33:56 +0000
Message-ID: <12307.patch.4e89b3c3ab2b@nixpkgs.nixlore.dev>
In-Reply-To: <12307@nixpkgs.nixlore.dev>
References: <12307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12307/commits/4e89b3c3ab2b5e2aaaf6f9fda49be91ba068cd09
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously in top-level.nix, and so could only be used in the nixos module system.
Like this we can also use assertions (which are a generally useful feature) in other (sub)module systems.
---
 nixos/modules/misc/assertions.nix             | 18 ++++++++++++++++++
 nixos/modules/system/activation/top-level.nix | 10 +++-------
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
index 3b50e60a0ffb..cf31f701bb3e 100644
--- a/nixos/modules/misc/assertions.nix
+++ b/nixos/modules/misc/assertions.nix
@@ -29,6 +29,24 @@ with lib;
       '';
     };
 
+    handle-assertions = mkOption {
+      internal = true;
+      type = types.unspecified;
+      description = ''
+        This is a function you can call to display all warnings to the user and
+        fail if any assertions fail.
+      '';
+    };
   };
   # impl of assertions is in <nixpkgs/nixos/modules/system/activation/top-level.nix>
+  config = {
+    handle-assertions =
+      let failed = map (x: x.message) (filter (x: !x.assertion) config.assertions);
+          showWarnings = inCategory: res: fold (w: x: builtins.trace "[1;31mwarning${inCategory}: ${w}[0m" x) res config.warnings;
+      in category: res: let inCategory = if category != "" then " in ${category}" else ""; in showWarnings inCategory (
+              if failed == [] then
+                res
+              else
+                throw "\nFailed assertions${inCategory}:\n${concatStringsSep "\n" (map (x: "- ${x}") failed)}");
+  };
 }
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 2d1b0ffb54ce..249bc59db45d 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -88,17 +88,13 @@ let
 
   # Handle assertions
 
-  failed = map (x: x.message) (filter (x: !x.assertion) config.assertions);
-
-  showWarnings = res: fold (w: x: builtins.trace "[1;31mwarning: ${w}[0m" x) res config.warnings;
-
   # Putting it all together.  This builds a store path containing
   # symlinks to the various parts of the built configuration (the
   # kernel, systemd units, init scripts, etc.) as well as a script
   # `switch-to-configuration' that activates the configuration and
   # makes it bootable.
-  baseSystem = showWarnings (
-    if [] == failed then pkgs.stdenv.mkDerivation {
+  baseSystem = config.handle-assertions "" (
+    pkgs.stdenv.mkDerivation {
       name = let hn = config.networking.hostName;
                  nn = if (hn != "") then hn else "unnamed";
           in "nixos-system-${nn}-${config.system.nixosLabel}";
@@ -121,7 +117,7 @@ let
 
       # Needed by switch-to-configuration.
       perl = "${pkgs.perl}/bin/perl -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl";
-  } else throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failed)}");
+  });
 
   # Replace runtime dependencies
   system = fold ({ oldDependency, newDependency }: drv:
