From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] codex: 0.179.0 -> 0.180.0
Date: Thu, 31 Dec 2026 21:20:42 +0000
Message-ID: <609962.patch.0a38e6c9be55@nixpkgs.nixlore.dev>
In-Reply-To: <609962@nixpkgs.nixlore.dev>
References: <609962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609962/commits/0a38e6c9be5585c69b67fd0c3f48fac615785e92
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd3cd6960121dd073265cbac0d10e1c5d84aa6d4)

Assisted-by: openai codex gpt-6.3-astra
---
 pkgs/by-name/co/codex/no-daemon_auto_start.patch | 4 ++--
 pkgs/by-name/co/codex/package.nix                | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/codex/no-daemon_auto_start.patch b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
index ac75c2e55149..3e02f23bf9cd 100644
--- a/pkgs/by-name/co/codex/no-daemon_auto_start.patch
+++ b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
@@ -1,7 +1,7 @@
 --- a/features/src/lib.rs
 +++ b/features/src/lib.rs
-@@ -1139,7 +1139,7 @@
-         id: Feature::DaemonAutoStart,
+@@ -1298,7 +1298,7 @@
+         audience: Audience::General,
          key: "daemon_auto_start",
          stage: Stage::Stable,
 -        default_enabled: true,
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index ddcd3c18f100..2965acf5cde1 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -70,21 +70,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.179.0";
+  version = "0.180.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-TXyJ7yfTp+hUZq0/7djwULjuhhJlfwqnyLkERGzMG1s=";
+    hash = "sha256-IrqQhxqJkGYSq58Ve0Tm8qFMx3lUIv/nmCOewzOuFM4=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "def35dcf1e9d26e96d542cbe87d9db15d088cb6b";
+  buildCommit = "cc8ab2ea5654c15673ca3095fee461c88429a0c3";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-eiAMnE6RaK460fMjfj/slbeb/56I/XfQ2gDLvv2NGE0=";
+  cargoHash = "sha256-Es5DHPT3fowbo0voRp9+vQxUPLGrbb1qZt3cL8Y5PxM=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
