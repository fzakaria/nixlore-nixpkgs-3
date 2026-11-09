From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-chain: 0-unstable-2025-03-25 -> 0.0.15
Date: Mon, 09 Nov 2026 19:03:52 +0000
Message-ID: <585644.patch.bd80a69c1b3d@nixpkgs.nixlore.dev>
In-Reply-To: <585644@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644/commits/bd80a69c1b3ded5fa97a6bc091f984ebebb81b74
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 4962105f88a6..6647ed36cc65 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -10,20 +10,20 @@
   stdenv, # for meta.broken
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
@@ -38,13 +38,14 @@ rustPlatform.buildRustPackage {
 
   nativeCheckInputs = [ git ];
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Tool for rebasing a chain of local git branches";
     homepage = "https://github.com/dashed/git-chain";
+    changelog = "https://github.com/dashed/git-chain/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "git-chain";
     maintainers = with lib.maintainers; [ bcyran ];
   };
-}
+})
