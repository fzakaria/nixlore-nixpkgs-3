From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] box86: modernizing
Date: Fri, 01 Jan 2027 18:53:54 +0000
Message-ID: <610247.patch.69d1dac8c6f8@nixpkgs.nixlore.dev>
In-Reply-To: <610247@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247/commits/69d1dac8c6f88a217be52fe410e9aec01a48bcd0
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box86/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
index c01ceccb0c21..e4dde72285ba 100644
--- a/pkgs/by-name/bo/box86/package.nix
+++ b/pkgs/by-name/bo/box86/package.nix
@@ -22,10 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -86,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://box86.org/";
     description = "Lets you run x86 Linux programs on non-x86 Linux systems";
-    changelog = "https://github.com/ptitSeb/box86/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ptitSeb/box86/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gador
