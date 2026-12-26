From: "Yunrui Zhu" <122845086+zz0-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.3.0-rc.4 -> 0.4.0-rc.1
Date: Sat, 26 Dec 2026 18:56:40 +0000
Message-ID: <607731.patch.29c6d5e086d3@nixpkgs.nixlore.dev>
In-Reply-To: <607731@nixpkgs.nixlore.dev>
References: <607731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607731/commits/29c6d5e086d34606df8134615b332a30e78b4489
X-GitHub-Login: zz0-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/deepseek-ai/deepseek-harness/compare/dsh-v0.3.0-rc.4...dsh-v0.4.0-rc.1

Assisted-by: DeepSeek Harness 0.4.0-alpha.1 (deepseek-flash)
---
 pkgs/by-name/de/deepseek-harness/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index f4f2c12a39d1..4acb9026b098 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.3.0-rc.4";
+  version = "0.4.0-rc.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-3jbAPnPdRI7RNo4X8sfSAkcPoTODgWOyXV/hmO30bCE=";
+    hash = "sha256-HO3T8easFdaiG8zrJf/dmZuGf5qa2Pk217PfV0ykZkM=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-oevol6kvPwPsUuzVAzCaDhCf92OFB+hgJVa/0a/0GBg=";
+    hash = "sha256-NsJdcUyez25Xjg4t12noUw13K8PWqdZptPJ71rhzSWk=";
   };
 
   nativeBuildInputs = [
@@ -65,7 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
+  # tsrs (used by `build`) ships an FHS-linked native binary that cannot
+  # execute in the Nix sandbox. Select the pure-JS TypeScript compiler instead.
   preBuild = ''
+    export DSH_TYPESCRIPT_COMPILER=typescript6
     export DSH_CLIENT_COMMIT_HASH=$(cat $src/.git-commit)
     export DSH_CLIENT_BUILD_PROFILE="official";
   '';
