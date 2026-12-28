From: "Andreas Lingenhag" <11538311+alingenhag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hledger-fmt: fix man page installation
Date: Mon, 28 Dec 2026 08:31:10 +0000
Message-ID: <608388.patch.1f6cbd982b1a@nixpkgs.nixlore.dev>
In-Reply-To: <608388@nixpkgs.nixlore.dev>
References: <608388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608388/commits/1f6cbd982b1aff2ed1bf49f86544dcd7671a571e
X-GitHub-Login: alingenhag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/hl/hledger-fmt/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/hl/hledger-fmt/package.nix b/pkgs/by-name/hl/hledger-fmt/package.nix
index e61553502f53..96cb5f938234 100644
--- a/pkgs/by-name/hl/hledger-fmt/package.nix
+++ b/pkgs/by-name/hl/hledger-fmt/package.nix
@@ -36,8 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    installManPage --name hledger-fmt.1 \
-      "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/assets/example.1"
+    installManPage --name hledger-fmt.1 "$releaseDir/assets/example.1"
   '';
 
   passthru.updateScript = nix-update-script { };
