From: "Gareth Davidson" <gaz@bitplane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rars-cli: provide xattr for Darwin quarantine tests
Date: Sun, 20 Dec 2026 08:08:07 +0000
Message-ID: <604977.patch.dae9463fb731@nixpkgs.nixlore.dev>
In-Reply-To: <604977@nixpkgs.nixlore.dev>
References: <604977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604977/commits/dae9463fb731e0d069caab02d49d999ecb25f7a6
X-GitHub-Login: bitplane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220080807.XV4fkGqTk1Oz-Vkyq4hy6cmdr_2UARI_bG5iifGHN-8@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ra/rars-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rars-cli/package.nix b/pkgs/by-name/ra/rars-cli/package.nix
index c8ac2e598bec..ee15dc75ee79 100644
--- a/pkgs/by-name/ra/rars-cli/package.nix
+++ b/pkgs/by-name/ra/rars-cli/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-Pb/mgY67zCraocWsge+7H50M+6IvNY032fpOPjNGkUg=";
 
   nativeBuildInputs = [ installShellFiles ];
-  nativeCheckInputs = [ python3 ];
+  nativeCheckInputs = [ python3 ] ++ lib.optional stdenv.hostPlatform.isDarwin python3.pkgs.xattr;
   env.TZDIR = "${tzdata}/share/zoneinfo";
 
   # The CLI tests use fixtures from the sibling library crate.
