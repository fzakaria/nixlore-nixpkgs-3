From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] box86: modernizing
Date: Fri, 01 Jan 2027 18:53:54 +0000
Message-ID: <610247.patch.b7d175564993@nixpkgs.nixlore.dev>
In-Reply-To: <610247@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247/commits/b7d1755649938b07f8cf1382f278b5aab12c9eab
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box86/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
index c01ceccb0c21..f9961fa43508 100644
--- a/pkgs/by-name/bo/box86/package.nix
+++ b/pkgs/by-name/bo/box86/package.nix
@@ -12,9 +12,6 @@
   hello-x86_32 ? if stdenv.hostPlatform.isx86_32 then hello else pkgsCross.gnu32.hello,
 }:
 
-# Currently only supported on specific archs
-assert withDynarec -> stdenv.hostPlatform.isAarch32;
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "box86";
   version = "0.3.8";
@@ -22,10 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ptitSeb";
     repo = "box86";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/xeyb4NK5ZzPevlAjjSnc6JAmsmqnx3slaMfPLL9dYI=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     python3
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://box86.org/";
     description = "Lets you run x86 Linux programs on non-x86 Linux systems";
-    changelog = "https://github.com/ptitSeb/box86/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ptitSeb/box86/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gador
