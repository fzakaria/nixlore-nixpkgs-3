From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.177.4 -> 0.178.0
Date: Wed, 16 Dec 2026 17:38:47 +0000
Message-ID: <603296.patch.0f457ebd0708@nixpkgs.nixlore.dev>
In-Reply-To: <603296@nixpkgs.nixlore.dev>
References: <603296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603296/commits/0f457ebd0708a4bf809588ed1139f3e54d9e37e2
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 58839f889dc3..d9b3b487d560 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.177.4";
+  version = "0.178.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-KPYgvk+sJ68urq3E+J/HlvAhv18s21kSCJ0f+z62ABA=";
+    hash = "sha256-ls/Hb3jtxm2XpWPpIh3cDmAgs0PDv65oMxF1vXmSkLQ=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "50c90d2e9294930c2a5ee77eb106498f1e2a096e";
+  buildCommit = "1009efd55b938f3e7c7e04d2ca19e4e54b2d389d";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-VhI0Y14sF+WoMW8TF6tJe1/Km1qcJ0P582tU1Z3zsqs=";
+  cargoHash = "sha256-X6rgy9ZvkJ4GN/eRWI27JNqSjzdhFUaQMR9JqZCuKIU=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
