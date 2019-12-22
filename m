From: "Ivar" <41924494+IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] Apply suggestions from code review
Date: Sun, 22 Dec 2019 17:04:44 +0000
Message-ID: <76180.patch.6dc7e7b6a668@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/6dc7e7b6a6687dff08c68c9aae7b725204358ead
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index 29ee7d12c745..881eb9669d52 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, tar, autoPatchelfHook, libusb1, libX11, libXtst, qt5, libglvnd }:
+{ stdenv, fetchzip, tar, autoPatchelfHook, libusb1, libX11, libXtst, qtbase, libglvnd }:
 stdenv.mkDerivation rec {
   name = "xp-pen-G430";
   version = "20190820";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     libusb1
     libX11
     libXtst
-    qt5.qtbase
+    qtbase
     libglvnd
     stdenv.cc.cc.lib
   ];
