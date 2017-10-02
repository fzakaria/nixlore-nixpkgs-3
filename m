From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] sheepdog: Add yasm and groff to dependencies
Date: Mon, 02 Oct 2017 16:34:23 +0000
Message-ID: <30025.patch.09d0104b6c04@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/09d0104b6c047923c21a03ffc81a465ea3fc1607
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index df41d327d088..6529dffb4d03 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper, curl, fcgi, automake, autoconf, libtool, pkgconfig
+{ stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper, curl, fcgi
+ , automake, autoconf, libtool, pkgconfig, groff, yasm
  , withSheepFs ? false
  , withHttp ? false
 }:
@@ -19,6 +20,8 @@ stdenv.mkDerivation rec {
     autoconf
     libtool
     pkgconfig
+    groff
+    yasm
     liburcu
     corosync
     zookeeper
