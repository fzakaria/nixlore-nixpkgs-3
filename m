From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrentRasterbar_1_0: use slightly older boost to fix build
Date: Wed, 03 Jan 2018 21:58:19 +0000
Message-ID: <33397.patch.2a648c179ae3@nixpkgs.nixlore.dev>
In-Reply-To: <33397@nixpkgs.nixlore.dev>
References: <33397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33397/commits/2a648c179ae36512c66daf71f73c6b1e2ce9c90d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 254740c34607..bfca6f38e648 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9834,7 +9834,9 @@ with pkgs;
 
   libtorrentRasterbar = callPackage ../development/libraries/libtorrent-rasterbar { };
 
-  libtorrentRasterbar_1_0 = callPackage ../development/libraries/libtorrent-rasterbar/1.0.nix { };
+  libtorrentRasterbar_1_0 = callPackage ../development/libraries/libtorrent-rasterbar/1.0.nix {
+    boost = boost165; # Doesn't support 1.66, https://github.com/arvidn/libtorrent/issues/2620
+  };
 
   libtoxcore-new = callPackage ../development/libraries/libtoxcore/new-api.nix { };
 
