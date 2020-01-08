From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPackages: recurse in to package sets so Hydra builds clippy
Date: Wed, 08 Jan 2020 13:53:18 +0000
Message-ID: <77320.patch.9ac466201f17@nixpkgs.nixlore.dev>
In-Reply-To: <77320@nixpkgs.nixlore.dev>
References: <77320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77320/commits/9ac466201f173fe0dd01e2fd3374556e892f43a5
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 60e31c6def47..34049487078d 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -9,7 +9,7 @@
 , newScope, callPackage
 , CoreFoundation, Security
 , llvmPackages_5
-, pkgsBuildTarget, pkgsBuildBuild
+, pkgsBuildTarget, pkgsBuildBuild, recurseIntoAttrs
 }: rec {
   toRustTarget = platform: with platform.parsed; let
     cpu_ = {
@@ -54,7 +54,7 @@
       version = bootstrapVersion;
       hashes = bootstrapHashes;
     };
-    stable = lib.makeScope newScope (self: let
+    stable = recurseIntoAttrs (lib.makeScope newScope (self: let
       # Like `buildRustPackages`, but may also contain prebuilt binaries to
       # break cycle. Just like `bootstrapTools` for nixpkgs as a whole,
       # nothing in the final package set should refer to this.
@@ -87,6 +87,6 @@
       };
       clippy = self.callPackage ./clippy.nix { inherit Security; };
       rls = self.callPackage ./rls { inherit CoreFoundation Security; };
-    });
+    }));
   };
 }
