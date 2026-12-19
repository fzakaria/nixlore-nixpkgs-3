From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-teams: 0.10.1 -> 0.11.0
Date: Sat, 19 Dec 2026 09:52:41 +0000
Message-ID: <604586.patch.831c48b33f0a@nixpkgs.nixlore.dev>
In-Reply-To: <604586@nixpkgs.nixlore.dev>
References: <604586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604586/commits/831c48b33f0a4d14a9afcd72deea5c10bbc91452
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danieldaeschle/rusty-teams/compare/v0.10.1...v0.11.0

Changelog: https://github.com/danieldaeschle/rusty-teams/releases/tag/v0.11.0
---
 pkgs/by-name/ru/rusty-teams/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-teams/package.nix b/pkgs/by-name/ru/rusty-teams/package.nix
index 8602baa50c6c..c97f4420a127 100644
--- a/pkgs/by-name/ru/rusty-teams/package.nix
+++ b/pkgs/by-name/ru/rusty-teams/package.nix
@@ -85,17 +85,17 @@ let
 in
 (rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) (finalAttrs: {
   pname = "rusty-teams";
-  version = "0.10.1";
+  version = "0.11.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "danieldaeschle";
     repo = "rusty-teams";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nfy9tb+8yzwCZyprZpNFsQfrTj8WcsFVnr/iH/1wg2I=";
+    hash = "sha256-qPbWotkGgjL4h8N4kTAPBevkiRyBVjge4ojhtI44TUM=";
   };
 
-  cargoHash = "sha256-Z7Q/ROrZ7ngZ2Ljp0y11jnTEOB7HG2prm38XHoHnLLw=";
+  cargoHash = "sha256-wwk6GXOazncxwN1g/S52dC1mwvbRzjk/WpceofDrIK0=";
 
   postPatch = ''
     # Upstream hardcodes clang + mold in .cargo/config.toml, conflicting with nixpkgs' stdenv
