From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] naproche: remove top with
Date: Thu, 31 Dec 2026 20:59:53 +0000
Message-ID: <609955.patch.317e0685cc10@nixpkgs.nixlore.dev>
In-Reply-To: <609955@nixpkgs.nixlore.dev>
References: <609955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609955/commits/317e0685cc107273a85f4e87e730d594c9f79183
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naproche/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/naproche/package.nix b/pkgs/by-name/na/naproche/package.nix
index 0fc960a2a058..64d98bfd60d2 100644
--- a/pkgs/by-name/na/naproche/package.nix
+++ b/pkgs/by-name/na/naproche/package.nix
@@ -6,8 +6,7 @@
   eprover,
 }:
 
-with haskellPackages;
-mkDerivation {
+haskellPackages.mkDerivation {
   pname = "Naproche-SAD";
   version = "0-unstable-2024-05-19";
 
@@ -21,10 +20,10 @@ mkDerivation {
   isExecutable = true;
 
   buildTools = [
-    hpack
+    haskellPackages.hpack
     makeWrapper
   ];
-  executableHaskellDepends = [
+  executableHaskellDepends = with haskellPackages; [
     base
     array
     bytestring
