From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-chain: 0-unstable-2025-03-25 -> 0.0.15
Date: Mon, 14 Dec 2026 22:39:31 +0000
Message-ID: <602527.patch.a1b09a8703ff@nixpkgs.nixlore.dev>
In-Reply-To: <602527@nixpkgs.nixlore.dev>
References: <602527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602527/commits/a1b09a8703ffdf8fcd91fa4ad5e2d2b29171457a
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 4962105f88a6..92a2a2a26a60 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -7,23 +7,23 @@
   openssl,
   git,
   nix-update-script,
-  stdenv, # for meta.broken
+  libgit2,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-chain";
-  version = "0-unstable-2025-03-25";
+  version = "0.0.15";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dashed";
     repo = "git-chain";
-    rev = "f6a6d365e6e3cce15e74649a421044a01fb4f68f";
-    hash = "sha256-lOAURUhR2Ts1DF8yW0WnovSWeZFC8UwR6j4cxoreonY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wqS5Htwh1zeD9bqMc3+T7WBKAPRjNXJsgnZ95Ah0a/0=";
   };
 
-  cargoHash = "sha256-0Ur80eIKQIsM5vyIt+9YpFufHTk97+T+KXoAkJE90Ag=";
+  cargoHash = "sha256-QWXBf7MoibwIsBWzkDwXDMfLjZHlBlfn3BZPzfdi5u0=";
 
   env = {
     LIBZ_SYS_STATIC = 0;
@@ -32,13 +32,24 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    libgit2
     zlib
     openssl
   ];
 
   nativeCheckInputs = [ git ];
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  checkFlags = [
+    # these use the github cli (`gh`)
+    "--skip=test_list_command_with_pr_flag"
+    "--skip=test_gh_cli_not_installed"
+    "--skip=test_pr_command_skips_existing_prs"
+    "--skip=test_pr_command_with_draft_flag"
+    "--skip=test_pr_command_creates_prs_for_chain"
+    "--skip=test_status_command_with_pr_flag"
+  ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Tool for rebasing a chain of local git branches";
@@ -47,4 +58,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "git-chain";
     maintainers = with lib.maintainers; [ bcyran ];
   };
-}
+})
