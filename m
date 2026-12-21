From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeltachat: 2.72.0 -> 2.73.0
Date: Mon, 21 Dec 2026 22:06:24 +0000
Message-ID: <605736.patch.e6c97ada9910@nixpkgs.nixlore.dev>
In-Reply-To: <605736@nixpkgs.nixlore.dev>
References: <605736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605736/commits/e6c97ada991070d74fd7ccda85e539bbf04b6c24
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chatmail/core/compare/v2.72.0...v2.73.0

Changelog: https://github.com/chatmail/core/blob/v2.73.0/CHANGELOG.md
---
 pkgs/by-name/li/libdeltachat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdeltachat/package.nix b/pkgs/by-name/li/libdeltachat/package.nix
index 39a1fdaa2bd3..17ac66590761 100644
--- a/pkgs/by-name/li/libdeltachat/package.nix
+++ b/pkgs/by-name/li/libdeltachat/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeltachat";
-  version = "2.72.0";
+  version = "2.73.0";
 
   src = fetchFromGitHub {
     owner = "chatmail";
     repo = "core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Na750mR8i8g9g1/d+LQteMnzmCeQtiTxLWXStxkp4NY=";
+    hash = "sha256-69TMQkhj0S8FkeKE/IfIqo6AFly3JiJXz7kTYIlJqSk=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "chatmail-core";
     inherit (finalAttrs) version src;
-    hash = "sha256-03cym22sNDRxB1e8tKPvn2RHzTclDnffB1tU5wGS6nc=";
+    hash = "sha256-9mUDfE9k26SLWoBEaC8bNoTvw3s2N1iv5EYt0r8wMbs=";
   };
 
   nativeBuildInputs = [
