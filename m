From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cachix: use extend instead of override
Date: Tue, 12 Mar 2019 22:23:05 +0000
Message-ID: <57545.patch.5e803e2f055f@nixpkgs.nixlore.dev>
In-Reply-To: <57545@nixpkgs.nixlore.dev>
References: <57545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57545/commits/5e803e2f055f1d78912fa6d8c1b015e0316d69b2
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cachix/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/cachix/default.nix b/pkgs/development/tools/cachix/default.nix
index 2d62ebbd3528..a0f1b6290353 100644
--- a/pkgs/development/tools/cachix/default.nix
+++ b/pkgs/development/tools/cachix/default.nix
@@ -1,8 +1,6 @@
-{ lib, haskellPackages, haskell }:
+{ haskellPackages, haskell }:
 
-(haskellPackages.override (old: {
-  overrides = lib.composeExtensions (old.overrides or (_: _: {})) (self: super: {
-    cachix = haskell.lib.justStaticExecutables (super.callPackage ./cachix.nix {});
-    cachix-api = super.callPackage ./cachix-api.nix {};
-  });
+(haskellPackages.extend (self: super: {
+  cachix = haskell.lib.justStaticExecutables (super.callPackage ./cachix.nix {});
+  cachix-api = super.callPackage ./cachix-api.nix {};
 })).cachix
