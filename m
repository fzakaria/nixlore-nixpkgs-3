From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] sheepdog: Add libqb to dependencies
Date: Mon, 02 Oct 2017 16:34:25 +0000
Message-ID: <30025.patch.e8168142d0ae@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/e8168142d0ae910a96de1c20fdd9a2a73d75e092
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index bf80477d6a70..84c21f472201 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper, curl, fcgi
- , automake, autoconf, libtool, pkgconfig, groff, yasm, systemd
+ , automake, autoconf, libtool, pkgconfig, groff, yasm, systemd, libqb
  , withSheepFs ? false
  , withHttp ? false
 }:
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
     groff
     yasm
     systemd
+    libqb
     liburcu
     corosync
     zookeeper
