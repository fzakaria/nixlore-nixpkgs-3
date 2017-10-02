From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] sheepdog: Add systemd to dependencies
Date: Mon, 02 Oct 2017 16:34:24 +0000
Message-ID: <30025.patch.2ac58b90c8cb@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/2ac58b90c8cb8c572c9e50ed72a100a0d9155f0d
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index 6529dffb4d03..bf80477d6a70 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper, curl, fcgi
- , automake, autoconf, libtool, pkgconfig, groff, yasm
+ , automake, autoconf, libtool, pkgconfig, groff, yasm, systemd
  , withSheepFs ? false
  , withHttp ? false
 }:
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     pkgconfig
     groff
     yasm
+    systemd
     liburcu
     corosync
     zookeeper
