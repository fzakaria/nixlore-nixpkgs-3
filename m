From: =?utf-8?q?L=C3=A9o_Colisson?= <leo.colisson@ens-paris-saclay.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud: fix qt wrapping
Date: Tue, 01 Oct 2019 15:46:40 +0000
Message-ID: <70187.patch.5945add75a15@nixpkgs.nixlore.dev>
In-Reply-To: <70187@nixpkgs.nixlore.dev>
References: <70187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70187/commits/5945add75a156e0ee79676bf896f696b054d0b61
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/owncloud-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index 7907365a6a39..c674956066ac 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, cmake, pkgconfig, qtbase, qtwebkit, qtkeychain, sqlite }:
+{ stdenv, fetchurl, mkDerivation, cmake, pkgconfig, qtbase, qtwebkit, qtkeychain, sqlite }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "owncloud-client";
   version = "2.5.4.11654";
 
