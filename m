From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: modules: clear documentation of priority overrides hierarchy
Date: Wed, 25 Sep 2019 02:42:28 +0000
Message-ID: <69397.patch.52fa350e1368@nixpkgs.nixlore.dev>
In-Reply-To: <69397@nixpkgs.nixlore.dev>
References: <69397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69397/commits/52fa350e1368b49e182388d36c42768b60dbb092
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derived from:
https://github.com/NixOS/nixpkgs/issues/69377 investivation & the screen play
---
 lib/modules.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index c3c903c1dfa8..880010cb5f05 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -515,10 +515,14 @@ rec {
       inherit priority content;
     };
 
-  mkOptionDefault = mkOverride 1500; # priority of option defaults
-  mkDefault = mkOverride 1000; # used in config sections of non-user modules to set a default
-  mkForce = mkOverride 50;
-  mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
+  # 0 - `nix-env` assignes this as default priority if value somehow came without priority
+  # 5 - `buildEnv` assignes this as default priority if other was not set before
+  mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’, and for overrides for virtualization purposes
+  mkForce = mkOverride 50; # use to override in cases when one admin-set values overlapping with other admin-set values
+  defaultPriority = 100; # default priority of admin-set values, and default priority if somehow in NixPkgs value did not got assigned priority
+  mkDefault = mkOverride 1000; # use to set defaults in config sections of NixPkgs-native modules (ex. default system-wide `env` variables, if admin not set them)
+  # ~1001~1499 - hardware-based overrides
+  mkOptionDefault = mkOverride 1500; # priority of default option values defaults, so all configuration overrides it by having higher priority
 
   mkStrict = builtins.trace "`mkStrict' is obsolete; use `mkOverride 0' instead." (mkOverride 0);
 
@@ -532,8 +536,6 @@ rec {
   mkBefore = mkOrder 500;
   mkAfter = mkOrder 1500;
 
-  # The default priority for things that don't have a priority specified.
-  defaultPriority = 100;
 
   # Convenient property used to transfer all definitions and their
   # properties from one option to another. This property is useful for
