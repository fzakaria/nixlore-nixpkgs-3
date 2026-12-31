From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] codex: 0.177.4 -> 0.179.0
Date: Thu, 31 Dec 2026 21:20:41 +0000
Message-ID: <609962.patch.2797495b929f@nixpkgs.nixlore.dev>
In-Reply-To: <609962@nixpkgs.nixlore.dev>
References: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962/commits/2797495b929f95f5a2cd85f6943aec6c07d24637
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9957eba20038054580d34c9dc4e42e9811687d2a)

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 37a8435c6744..ddcd3c18f100 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -70,21 +70,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.177.4";
+  version = "0.179.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-KPYgvk+sJ68urq3E+J/HlvAhv18s21kSCJ0f+z62ABA=";
+    hash = "sha256-TXyJ7yfTp+hUZq0/7djwULjuhhJlfwqnyLkERGzMG1s=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "50c90d2e9294930c2a5ee77eb106498f1e2a096e";
+  buildCommit = "def35dcf1e9d26e96d542cbe87d9db15d088cb6b";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-VhI0Y14sF+WoMW8TF6tJe1/Km1qcJ0P582tU1Z3zsqs=";
+  cargoHash = "sha256-eiAMnE6RaK460fMjfj/slbeb/56I/XfQ2gDLvv2NGE0=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
