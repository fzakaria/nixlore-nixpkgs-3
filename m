From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] qbittorrent: SourceForge -> GitHub
Date: Wed, 30 May 2018 10:17:36 +0000
Message-ID: <41252.patch.6ebea4f940dd@nixpkgs.nixlore.dev>
In-Reply-To: <41252@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252/commits/6ebea4f940dd9c0f8c4b2a41e01f760030cc1ea7
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/qbittorrent/default.nix             | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index b2e9333beb3e..9c3f50f99492 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, which
+{ stdenv, fetchFromGitHub, pkgconfig, which
 , boost, libtorrentRasterbar, qtbase, qttools, qtsvg
 , debugSupport ? false # Debugging
 , guiSupport ? true, dbus_libs ? null # GUI (disable to run headless)
@@ -12,9 +12,11 @@ stdenv.mkDerivation rec {
   name = "qbittorrent-${version}";
   version = "4.1.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/qbittorrent/${name}.tar.xz";
-    sha256 = "0fdr74sc31x421sb69vlgal1hxpccjxxk8hrrzz9f5bg4jv895pw";
+  src = fetchFromGitHub {
+    rev = "release-${version}";
+    owner = "qbittorrent";
+    repo = "qbittorrent";
+    sha256 = "0l4gam4x4ikrwsrkllz65xqhkkax2rawn094g2s0s7ppzylx1rbw";
   };
 
   nativeBuildInputs = [ pkgconfig which ];
