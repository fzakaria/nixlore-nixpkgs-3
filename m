From: "Tom Bereknyei" <tom@dds.mil>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Temp fix for Azure in NixOps
Date: Sat, 22 Sep 2018 20:35:30 +0000
Message-ID: <47188.patch.a94dbc2c7556@nixpkgs.nixlore.dev>
In-Reply-To: <47188@nixpkgs.nixlore.dev>
References: <47188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47188/commits/a94dbc2c7556e077a495197b4550252386f9bb73
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nixops/unstable.nix    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/package-management/nixops/unstable.nix b/pkgs/tools/package-management/nixops/unstable.nix
index 88d9d0c94bef..d6dc2a7af2bb 100644
--- a/pkgs/tools/package-management/nixops/unstable.nix
+++ b/pkgs/tools/package-management/nixops/unstable.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchurl }:
+{ pkgs, newScope, callPackage, fetchurl }:
 
 # To upgrade pick the hydra job of the nixops revision that you want to upgrade
 # to from: https://hydra.nixos.org/job/nixops/master/tarball
@@ -13,15 +13,15 @@ callPackage ./generic.nix (rec {
   # # Marking unstable as broken, instead of using the pinned version,
   # # like stable does You might be able to use the following code (as
   # # in stable), to run unstable against the pinned packages
-  # python2Packages = pkgs.python2Packages.override {
-  #   overrides = (self: super: let callPackage = newScope self; in {
-  #     azure-mgmt-compute = callPackage ./azure-mgmt-compute { };
-  #     azure-mgmt-network = callPackage ./azure-mgmt-network { };
-  #     azure-mgmt-nspkg = callPackage ./azure-mgmt-nspkg { };
-  #     azure-mgmt-resource = callPackage ./azure-mgmt-resource { };
-  #     azure-mgmt-storage = callPackage ./azure-mgmt-storage { };
-  #   });
-  # };
+   python2Packages = pkgs.python2Packages.override {
+     overrides = (self: super: let callPackage = newScope self; in {
+       azure-mgmt-compute = callPackage ./azure-mgmt-compute { };
+       azure-mgmt-network = callPackage ./azure-mgmt-network { };
+       azure-mgmt-nspkg = callPackage ./azure-mgmt-nspkg { };
+       azure-mgmt-resource = callPackage ./azure-mgmt-resource { };
+       azure-mgmt-storage = callPackage ./azure-mgmt-storage { };
+     });
+   };
   # # otherwise
   # # see https://github.com/NixOS/nixpkgs/pull/52550
   # # see https://github.com/NixOS/nixops/issues/1065
