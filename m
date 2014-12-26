From: "muflax" <mail@muflax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bup: update to 0.26 and adopt it
Date: Fri, 26 Dec 2014 04:47:43 +0000
Message-ID: <5471.patch.3fcb40fd73d5@nixpkgs.nixlore.dev>
In-Reply-To: <5471@nixpkgs.nixlore.dev>
References: <5471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5471/commits/3fcb40fd73d50e361b8d7b82023299480f7f26eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/bup/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index d1748cc252ef..97ad5e989440 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -1,19 +1,18 @@
-{ stdenv, fetchgit, python, pyxattr, pylibacl, setuptools, fuse, git, perl, pandoc, makeWrapper
+{ stdenv, fetchzip, python, pyxattr, pylibacl, setuptools, fuse, git, perl, pandoc, makeWrapper
 , par2cmdline, par2Support ? false }:
 
 assert par2Support -> par2cmdline != null;
 
-let rev = "96c6fa2a70425fff1e73d2e0945f8e242411ab58"; in
+let version = "0.26"; in
 
 with stdenv.lib;
 
 stdenv.mkDerivation {
-  name = "bup-0.25-rc1-107-${stdenv.lib.strings.substring 0 7 rev}";
+  name = "bup-${version}";
 
-  src = fetchgit {
-    url = "https://github.com/bup/bup.git";
-    inherit rev;
-    sha256 = "0d9hgyh1g5qcpdvnqv3a5zy67x79yx9qx557rxrnxyzqckp9v75n";
+  src = fetchzip {
+    url = "https://github.com/bup/bup/archive/${version}.tar.gz";
+    sha256 = "0g7b0xl3kg0z6rn81fvzl1xnvva305i7pjih2hm68mcj0adk3v0d";
   };
 
   buildInputs = [ python git ];
@@ -56,5 +55,7 @@ stdenv.mkDerivation {
     '';
 
     hydraPlatforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ muflax ];
+
   };
 }
