From: "TyceHerrman" <22066434+TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghost-complete: 0.18.0 -> 0.19.1
Date: Mon, 21 Dec 2026 19:54:02 +0000
Message-ID: <605677.patch.7a2109b652d4@nixpkgs.nixlore.dev>
In-Reply-To: <605677@nixpkgs.nixlore.dev>
References: <605677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605677/commits/7a2109b652d4dd90f724a00a1ed73eb062805197
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/StanMarek/ghost-complete/blob/v0.19.1/CHANGELOG.md#0191---2026-10-03
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/gh/ghost-complete/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gh/ghost-complete/package.nix b/pkgs/by-name/gh/ghost-complete/package.nix
index 993ae1440e44..dba5c509d57b 100644
--- a/pkgs/by-name/gh/ghost-complete/package.nix
+++ b/pkgs/by-name/gh/ghost-complete/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
   zstd,
   nix-update-script,
   versionCheckHook,
@@ -10,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ghost-complete";
-  version = "0.18.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "StanMarek";
     repo = "ghost-complete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AOhH98qGHISf8AZw3MSMnS5ADL6wQJ5jlo4PXsw7CAo=";
+    hash = "sha256-s68BXi89MiNOSQvVjapp7eWZA4w2+VetH3IqZPUfDOQ=";
   };
 
   __structuredAttrs = true;
@@ -29,11 +30,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"-C", "link-arg=-fuse-ld=/usr/bin/ld",' ""
   '';
 
-  cargoHash = "sha256-l1Gp9FVtrGhzobM2Wdq110y1W7V6PNsQsJLBJ3sgOEs=";
+  cargoHash = "sha256-oRtttkv3fMRTrztDSaGFcyHppiIfEh6kSUTbdyvbJi0=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ zstd ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
   cargoBuildFlags = [ "--package=ghost-complete" ];
 
