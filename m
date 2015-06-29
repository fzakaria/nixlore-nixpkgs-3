From: =?utf-8?q?Micha=C5=82_Pa=C5=82ka?= <michal.palka@chalmers.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glusterfs: fix
Date: Mon, 29 Jun 2015 12:06:55 +0000
Message-ID: <8556.patch.96c6b044ce70@nixpkgs.nixlore.dev>
In-Reply-To: <8556@nixpkgs.nixlore.dev>
References: <8556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8556/commits/96c6b044ce706153368569dc9adad32d9d2c2084
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include acl in propagatedBuildInputs for glusterfs, as glusterfs headers refer to acl headers.
---
 pkgs/tools/filesystems/glusterfs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
index 57b36875a51d..9ad8075c07e8 100644
--- a/pkgs/tools/filesystems/glusterfs/default.nix
+++ b/pkgs/tools/filesystems/glusterfs/default.nix
@@ -15,13 +15,15 @@ let
   buildInputs = [
     fuse bison flex_2_5_35 openssl python ncurses readline
     autoconf automake libtool pkgconfig zlib libaio libxml2
-    acl sqlite liburcu attr
+    sqlite liburcu attr
   ];
+  propagatedBuildInputs = [ acl ];
 in
 stdenv.mkDerivation
 rec {
   inherit (s) name version;
   inherit buildInputs;
+  inherit propagatedBuildInputs;
 
   preConfigure = ''
     ./autogen.sh
