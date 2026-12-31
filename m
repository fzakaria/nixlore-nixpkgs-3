From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] codex: 0.174.0 -> 0.175.0
Date: Thu, 31 Dec 2026 21:20:38 +0000
Message-ID: <609962.patch.61b548c4d6d3@nixpkgs.nixlore.dev>
In-Reply-To: <609962@nixpkgs.nixlore.dev>
References: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962/commits/61b548c4d6d31e18fa8bb65ebc7498974f37defd
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 47f7a02cae20f768a28b93d03956191bf306b430)

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 0e5d7d2a9393..2928f54b0747 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.174.0";
+  version = "0.175.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-JkvW9yFohZqonbZNXoyEdsf7Sg1fEH7s1EmZZTN+l90=";
+    hash = "sha256-LKMtupZo+jW1wm+xZQYoWH6YUeEil71sVrdVUQDe1fo=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "2d42293d1d32079068f1e4ed8aa70fdbf146ec01";
+  buildCommit = "e238de1bcd1053af0d24da373a37391f5dd4df63";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-5xsIONz9mIts27e/116pwa2e+zsQnvFSW6zQsFcJYwk=";
+  cargoHash = "sha256-djG9FMcOASdj817K+L/IXQdiMhFHh0NJZaE/TrnmnjU=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
