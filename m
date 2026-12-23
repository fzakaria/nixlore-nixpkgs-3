From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-teams: 0.11.0 -> 0.12.0
Date: Wed, 23 Dec 2026 20:40:35 +0000
Message-ID: <606629.patch.6986d6a278b1@nixpkgs.nixlore.dev>
In-Reply-To: <606629@nixpkgs.nixlore.dev>
References: <606629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606629/commits/6986d6a278b18ff12d67c7637d07c8f4507791c8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danieldaeschle/rusty-teams/compare/v0.11.0...v0.12.0

Changelog: https://github.com/danieldaeschle/rusty-teams/releases/tag/v0.12.0
---
 pkgs/by-name/ru/rusty-teams/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-teams/package.nix b/pkgs/by-name/ru/rusty-teams/package.nix
index 9ff36b07df86..a8b097289f79 100644
--- a/pkgs/by-name/ru/rusty-teams/package.nix
+++ b/pkgs/by-name/ru/rusty-teams/package.nix
@@ -85,17 +85,17 @@ let
 in
 (rustPlatform.buildRustPackage.override { stdenv = clangStdenv; }) (finalAttrs: {
   pname = "rusty-teams";
-  version = "0.11.0";
+  version = "0.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "danieldaeschle";
     repo = "rusty-teams";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qPbWotkGgjL4h8N4kTAPBevkiRyBVjge4ojhtI44TUM=";
+    hash = "sha256-5ZrcP5D2m43l1a6BOHhPxPe7s6pH+K9mh110FVumIBk=";
   };
 
-  cargoHash = "sha256-wwk6GXOazncxwN1g/S52dC1mwvbRzjk/WpceofDrIK0=";
+  cargoHash = "sha256-HW/B5npUP/Dll/MpDXNl5UseQ4K9rdtcxW6BHsfHWIE=";
 
   postPatch = ''
     # Upstream hardcodes clang + mold in .cargo/config.toml, conflicting with nixpkgs' stdenv
