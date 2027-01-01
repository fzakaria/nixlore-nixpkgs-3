From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] box86: modernizing
Date: Fri, 01 Jan 2027 18:53:54 +0000
Message-ID: <610247.patch.c1a8eea47aee@nixpkgs.nixlore.dev>
In-Reply-To: <610247@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247/commits/c1a8eea47aee30b5cf10944ee255ffd0689b1d44
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box86/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
index c089a15938df..f9961fa43508 100644
--- a/pkgs/by-name/bo/box86/package.nix
+++ b/pkgs/by-name/bo/box86/package.nix
@@ -19,10 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -83,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://box86.org/";
     description = "Lets you run x86 Linux programs on non-x86 Linux systems";
-    changelog = "https://github.com/ptitSeb/box86/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ptitSeb/box86/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gador
