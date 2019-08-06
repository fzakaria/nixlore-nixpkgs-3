From: "Benjamin Scholtz" <bscholtz.bds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifyd: update cargoSha256 hash
Date: Tue, 06 Aug 2019 20:56:43 +0000
Message-ID: <66233.patch.b7acddecf61a@nixpkgs.nixlore.dev>
In-Reply-To: <66233@nixpkgs.nixlore.dev>
References: <66233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66233/commits/b7acddecf61a0ea8b5281a5c77cd9cc635a5ad20
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing, the Cargo package hash is incorrect. This has been updated, and works locally.
---
 pkgs/applications/audio/spotifyd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
index 5f064cf4e885..3daed9f63501 100644
--- a/pkgs/applications/audio/spotifyd/default.nix
+++ b/pkgs/applications/audio/spotifyd/default.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "1iybk9xrrvhrcl2xl5r2xhyn1ydhrgwnnb8ldhsw5c16b32z03q1";
   };
 
-  cargoSha256 = "0879p1h32259schmy8j3xnwpw3sw80f8mrj8s6b5aihi3yyzz521";
+  cargoSha256 = "1dzg4sb95ixjfhx6n4w2rgrq4481vw01nsdrbm746mz7nm71csk3";
 
   cargoBuildFlags = [
     "--no-default-features"
