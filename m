From: "Vaibhav Sagar" <vaibhav.sagar@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cachix: compose overrides
Date: Tue, 12 Mar 2019 22:23:04 +0000
Message-ID: <57545.patch.1c4a1e3eba4d@nixpkgs.nixlore.dev>
In-Reply-To: <57545@nixpkgs.nixlore.dev>
References: <57545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57545/commits/1c4a1e3eba4d7f489c8a0155232cf7784dca65f5
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cachix/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/cachix/default.nix b/pkgs/development/tools/cachix/default.nix
index 94527c8a4b50..2d62ebbd3528 100644
--- a/pkgs/development/tools/cachix/default.nix
+++ b/pkgs/development/tools/cachix/default.nix
@@ -1,8 +1,8 @@
-{ haskellPackages, haskell }:
+{ lib, haskellPackages, haskell }:
 
-(haskellPackages.override {
-  overrides = self: super: {
+(haskellPackages.override (old: {
+  overrides = lib.composeExtensions (old.overrides or (_: _: {})) (self: super: {
     cachix = haskell.lib.justStaticExecutables (super.callPackage ./cachix.nix {});
     cachix-api = super.callPackage ./cachix-api.nix {};
-  };
-}).cachix
+  });
+})).cachix
