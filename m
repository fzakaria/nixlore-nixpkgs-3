From: "Esteve Fernandez" <33620+esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/by-name/ta/tangled-knot/package.nix
Date: Mon, 21 Dec 2026 22:08:50 +0000
Message-ID: <605737.patch.92fe15db2b9d@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/92fe15db2b9d46da779b5fdbd5f9aeae00224822
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 pkgs/by-name/ta/tangled-knot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
index 5eee649562e2..83c6223a91ad 100644
--- a/pkgs/by-name/ta/tangled-knot/package.nix
+++ b/pkgs/by-name/ta/tangled-knot/package.nix
@@ -73,7 +73,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     tests.nixos = nixosTests.tangled-knot;
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)$" ];
+      extraArgs = [
+         "--version-regex"
+         "v(\\d+\\.\\d+\\.\\d+)$"
+      ];
     };
   };
 
