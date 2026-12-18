From: "mael-queau" <github.defendant847@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pumpkin: remove unnecessary build dependency and add missing source
Date: Fri, 18 Dec 2026 16:34:47 +0000
Message-ID: <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293/commits/59d9608863a6a392e401229bc8c28a2cf7e48f76
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163447.Cs_aQCb5e6SY2Y9WX7DJ9evDZI_wFI_osHpGT1Nsxc4@z>

---
 pkgs/by-name/pu/pumpkin/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index 6cec4ba58139..8b5dea34bebd 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -3,7 +3,6 @@
   rustPlatform,
   fetchurl,
   fetchFromGitHub,
-  rustfmt,
   aws-lc,
   pkg-config,
   zstd,
@@ -11,7 +10,7 @@
   nixosTests,
 }:
 let
-  # As per the Pumpkin flake.nix:
+  # As per https://github.com/Pumpkin-MC/Pumpkin/blob/master/flake.nix :
   # > The vanilla datapack is not in the repository. The pumpkin-data build script
   # > downloads the server jar for it, which the build sandbox forbids, so fetch the
   # > jar here and hand it to the script. Keep the url and hash in step with
@@ -41,7 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-ytZNjOohzpzThcQkQnloN1vGzLayLvnaqByEMUD5gw8=";
 
   nativeBuildInputs = [
-    rustfmt
     pkg-config
   ];
 
