From: "nokazn" <41154684+nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proto: 0.64.0 -> 0.65.3
Date: Thu, 31 Dec 2026 10:59:22 +0000
Message-ID: <609779.patch.020cafc35366@nixpkgs.nixlore.dev>
In-Reply-To: <609779@nixpkgs.nixlore.dev>
References: <609779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609779/commits/020cafc35366dd0b2a3fd186a528c510361a0c4b
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/titon/proto/releases/tag/v0.65.3
Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/pr/proto/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
index 8353bd3f0d40..c282cd7a16f4 100644
--- a/pkgs/by-name/pr/proto/package.nix
+++ b/pkgs/by-name/pr/proto/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proto";
-  version = "0.64.0";
+  version = "0.65.3";
 
   src = fetchFromGitHub {
-    owner = "moonrepo";
+    owner = "titon";
     repo = "proto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XnydyEquTRxCMq8fCkddMwg3ZJrrqPOSFF/eU3iSAQQ=";
+    hash = "sha256-0LODDN2TUhJe376FcHBK7i18NR66gMAvlPq18tig2ZQ=";
   };
 
-  cargoHash = "sha256-oz2VEsq0ZMSVIFhlsI9v5sobptLJnVucNfqk+vRDmlU=";
+  cargoHash = "sha256-IIEQ/AS1lZTj2UpNHs3wXvfjFD4+LuDeS4xZUBE7+yg=";
 
   buildInputs = [
     aws-lc
@@ -55,8 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     longDescription = ''
       proto is a pluggable next-generation version manager for multiple programming languages. A unified toolchain.
     '';
-    homepage = "https://moonrepo.dev/proto";
-    changelog = "https://github.com/moonrepo/proto/releases/tag/v${finalAttrs.version}";
+    homepage = "https://titon.dev/proto";
+    changelog = "https://github.com/titon/proto/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nokazn ];
     mainProgram = "proto";
