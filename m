From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qucs-s: add wrapGAppsHook3
Date: Sat, 26 Dec 2026 15:49:34 +0000
Message-ID: <607681.patch.7675c598c2bc@nixpkgs.nixlore.dev>
In-Reply-To: <607681@nixpkgs.nixlore.dev>
References: <607681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607681/commits/7675c598c2bcec700a20826de18817e114742d77
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucs-s/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qu/qucs-s/package.nix b/pkgs/by-name/qu/qucs-s/package.nix
index c53546c3ee8a..eb74a9cfa130 100644
--- a/pkgs/by-name/qu/qucs-s/package.nix
+++ b/pkgs/by-name/qu/qucs-s/package.nix
@@ -11,6 +11,7 @@
   ngspice,
   qucsator-rf,
   qt6Packages,
+  wrapGAppsHook3,
   kernels ? [
     ngspice
     qucsator-rf
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     flex
     bison
     qt6Packages.wrapQtAppsHook
+    wrapGAppsHook3 # required for FileChooser
     cmake
   ];
   buildInputs =
