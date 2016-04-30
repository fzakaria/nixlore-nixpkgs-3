From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] BittorrentSync 1.4: changed mirror
Date: Sat, 30 Apr 2016 13:18:56 +0000
Message-ID: <15101.patch.f6f69f1cf354@nixpkgs.nixlore.dev>
In-Reply-To: <15101@nixpkgs.nixlore.dev>
References: <15101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15101/commits/f6f69f1cf354c8390ed0f6e8a7d7096a0da8ca79
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the location of the mirror, because bittorrent.com doesn't host these versions anymore.
---
 pkgs/applications/networking/bittorrentsync/1.4.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/bittorrentsync/1.4.x.nix b/pkgs/applications/networking/bittorrentsync/1.4.x.nix
index 1b439daa853e..8b2f38b820a3 100644
--- a/pkgs/applications/networking/bittorrentsync/1.4.x.nix
+++ b/pkgs/applications/networking/bittorrentsync/1.4.x.nix
@@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
   version = "1.4.110";
 
   src  = fetchurl {
-    url  = "http://syncapp.bittorrent.com/${version}/btsync_${arch}-${version}.tar.gz";
+    #url  = "http://syncapp.bittorrent.com/${version}/btsync_${arch}-${version}.tar.gz";
+    url  = "http://archive.yeasoft.net/btsync/${version}/btsync_${arch}-${version}.tar.gz";
     inherit sha256;
   };
 
