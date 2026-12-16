From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: fix rustc and cargo override optimization
Date: Wed, 16 Dec 2026 19:46:12 +0000
Message-ID: <603381.patch.f63977387190@nixpkgs.nixlore.dev>
In-Reply-To: <603381@nixpkgs.nixlore.dev>
References: <603381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603381/commits/f639773871907aff1b5e545cc5eab0046cfd03c7
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if both rustc and cargo are overridden, the previous code would
still evaluate pkgsBuildBuild.rustc. Make the nix code even lazier, to
avoid evaluating pkgsBuildBuild/pkgsBuildHost if both rustc and cargo
are provided.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/all-packages.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0faf80b2f067..16bb9aa74e3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3673,15 +3673,14 @@ with pkgs;
         stdenv = stdenvNoCC; # Some build targets without libc will fail to evaluate with a normal stdenv.
       }
       // (
-        if targetAlreadyIncluded then
+        let
           # Optimization
-          {
-            inherit (pkgsBuildBuild) rustc cargo;
-          }
-        else
-          {
-            inherit (pkgsBuildHost) rustc cargo;
-          }
+          pkgsRust = if targetAlreadyIncluded then pkgsBuildBuild else pkgsBuildHost;
+        in
+        {
+          rustc = pkgsRust.rustc;
+          cargo = pkgsRust.cargo;
+        }
       )
     );
   buildRustCrateHelpers = callPackage ../build-support/rust/build-rust-crate/helpers.nix { };
