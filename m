From: "Timofei Kushnir" <timophey@rdp.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Follow-ups to contributors' comments
Date: Wed, 28 Feb 2018 07:36:55 +0000
Message-ID: <36110.patch.dba71d8659db@nixpkgs.nixlore.dev>
In-Reply-To: <36110@nixpkgs.nixlore.dev>
References: <36110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36110/commits/dba71d8659dbe53d0657fa8b1509ed86dff03f34
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `gcc` was removed from `nativeBuildInputs`
- ccache version updated to 3.4.1
- added `man` subpackage
---
 pkgs/development/tools/misc/ccache/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index 9d44e0b707ba..34d1d8a829b1 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -1,18 +1,20 @@
-{ stdenv, fetchurl, fetchpatch, runCommand, perl, gcc, zlib, makeWrapper }:
+{ stdenv, fetchurl, fetchpatch, runCommand, perl, zlib, makeWrapper }:
 
 let ccache = stdenv.mkDerivation rec {
   name = "ccache-${version}";
-  version = "3.4";
+  version = "3.4.1";
 
   src = fetchurl {
-    sha256 = "0sfisvjs2iham29flxgmnfg7kzqz66bhk6q0qcwbdv1n569say5j";
+    sha256 = "1pppi4jbkkj641cdynmc35jaj40jjicw7gj75ran5qs5886jcblc";
     url = "mirror://samba/ccache/${name}.tar.xz";
   };
 
-  nativeBuildInputs = [ perl gcc ];
+  nativeBuildInputs = [ perl ];
 
   buildInputs = [ zlib ];
 
+  outputs = [ "out" "man" ];
+
   # non to be fail on filesystems with unconventional blocksizes (zfs on Hydra?)
   patches = [
     ./fix-debug-prefix-map-suite.patch
