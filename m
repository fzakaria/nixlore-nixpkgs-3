From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] milou: add new kitemmodels dependency
Date: Wed, 16 Oct 2019 13:26:11 +0000
Message-ID: <71232.patch.b61f67a5d958@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232/commits/b61f67a5d958597a4b0663b839b9149ad0f7e0e4
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/milou.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/milou.nix b/pkgs/desktops/plasma-5/milou.nix
index db019db358bb..9a9a6ee3ce4a 100644
--- a/pkgs/desktops/plasma-5/milou.nix
+++ b/pkgs/desktops/plasma-5/milou.nix
@@ -1,7 +1,8 @@
 {
   mkDerivation,
   extra-cmake-modules,
-  kcoreaddons, kdeclarative, ki18n, krunner, kservice, plasma-framework,
+  kcoreaddons, kdeclarative, ki18n, krunner, kservice, kitemmodels,
+  plasma-framework,
   qtscript, qtdeclarative
 }:
 
@@ -9,7 +10,7 @@ mkDerivation {
   name = "milou";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    kcoreaddons kdeclarative ki18n krunner kservice plasma-framework
+    kcoreaddons kdeclarative ki18n krunner kservice kitemmodels plasma-framework
     qtdeclarative qtscript
   ];
 }
