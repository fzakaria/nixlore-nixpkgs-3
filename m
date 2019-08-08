From: "Sam Willis" <gh@mail.samw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 19:35:23 +0000
Message-ID: <66340.patch.d81a46364fb0@nixpkgs.nixlore.dev>
In-Reply-To: <66340@nixpkgs.nixlore.dev>
References: <66340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66340/commits/d81a46364fb06155eb6186d8c75663a7eb2721f0
X-GitHub-Login: sam-willis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #66339

See: #65399
---
 pkgs/applications/networking/p2p/qbittorrent/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index 9d2ac8ed3843..7ffd79edba43 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pkgconfig
+{ mkDerivation, lib, fetchFromGitHub, pkgconfig
 , boost, libtorrentRasterbar, qtbase, qttools, qtsvg
 , debugSupport ? false # Debugging
 , guiSupport ? true, dbus ? null # GUI (disable to run headless)
@@ -6,9 +6,9 @@
 }:
 
 assert guiSupport -> (dbus != null);
-with stdenv.lib;
+with lib;
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   name = "qbittorrent-${version}";
   version = "4.1.7";
 
