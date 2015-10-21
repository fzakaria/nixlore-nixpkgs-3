From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] kgpg: wrap with path to gpg
Date: Wed, 21 Oct 2015 14:31:47 +0000
Message-ID: <10514.patch.6884033ffbf1@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/6884033ffbf1bcfcc898716a39f2cc280c6b800f
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #5697.
---
 pkgs/applications/kde-apps-15.08/kgpg.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/kde-apps-15.08/kgpg.nix b/pkgs/applications/kde-apps-15.08/kgpg.nix
index cf3fe20d5d7e..3ee925197189 100644
--- a/pkgs/applications/kde-apps-15.08/kgpg.nix
+++ b/pkgs/applications/kde-apps-15.08/kgpg.nix
@@ -2,12 +2,14 @@
 , lib
 , automoc4
 , cmake
+, makeWrapper
 , perl
 , pkgconfig
 , boost
 , gpgme
 , kdelibs
 , kdepimlibs
+, gnupg
 }:
 
 kdeApp {
@@ -15,6 +17,7 @@ kdeApp {
   nativeBuildInputs = [
     automoc4
     cmake
+    makeWrapper
     perl
     pkgconfig
   ];
@@ -24,6 +27,10 @@ kdeApp {
     kdelibs
     kdepimlibs
   ];
+  postInstall = ''
+    wrapProgram "$out/bin/kgpg" \
+        --prefix PATH : "${gnupg}/bin"
+  '';
   meta = {
     license = [ lib.licenses.gpl2 ];
     maintainers = [ lib.maintainers.ttuegel ];
