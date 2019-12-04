From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildImageWithNixDb: export USER
Date: Wed, 04 Dec 2019 01:15:12 +0000
Message-ID: <74959.patch.671226c29001@nixpkgs.nixlore.dev>
In-Reply-To: <74959@nixpkgs.nixlore.dev>
References: <74959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74959/commits/671226c2900168e461517fd06c4ad18a2c79f234
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes to Nix user detection (./src/nix-channel/nix-channel.cc#L-166)
cause this function to error. Exporting USER fixes this.
---
 pkgs/build-support/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 37b25232b961..055aef3945e9 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -845,6 +845,7 @@ rec {
         echo "         be better to only have one layer that contains a nix store."
 
         export NIX_REMOTE=local?root=$PWD
+        export USER=root
         ${nix}/bin/nix-store --load-db < ${closureInfo {rootPaths = contentsList;}}/registration
 
         mkdir -p nix/var/nix/gcroots/docker/
