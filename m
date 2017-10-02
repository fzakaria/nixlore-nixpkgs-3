From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] sheepdog: Rename zookeper to zookeper_mt as that is the name of the library for zookeeper
Date: Mon, 02 Oct 2017 16:34:26 +0000
Message-ID: <30025.patch.d74d16aa50b2@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/d74d16aa50b2636a8130e0fa1afcb48b48287c2d
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index 84c21f472201..8655c6d4e8f6 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper, curl, fcgi
+{ stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper_mt, curl, fcgi
  , automake, autoconf, libtool, pkgconfig, groff, yasm, systemd, libqb
  , withSheepFs ? false
  , withHttp ? false
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     libqb
     liburcu
     corosync
-    zookeeper
+    zookeeper_mt
   ] ++ stdenv.lib.optional withSheepFs [
     fuse
   ] ++ stdenv.lib.optional withHttp [
