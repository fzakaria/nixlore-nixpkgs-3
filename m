From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] cosmic-randr: remove wayland
Date: Mon, 14 Dec 2026 17:54:39 +0000
Message-ID: <602412.patch.8515f55c1acf@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/8515f55c1acf58c30512d45e39509e2903e28a7b
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `wayland-client` in `cosmic-randr` doesn't depend on an external library.
---
 pkgs/by-name/co/cosmic-randr/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
index 3f54fa451de1..7f5c7ad7db8c 100644
--- a/pkgs/by-name/co/cosmic-randr/package.nix
+++ b/pkgs/by-name/co/cosmic-randr/package.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   rustPlatform,
   just,
-  pkg-config,
-  wayland,
   nix-update-script,
   nixosTests,
 }:
@@ -29,11 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     just
-    pkg-config
   ];
 
-  buildInputs = [ wayland ];
-
   dontUseJustBuild = true;
   dontUseJustCheck = true;
 
