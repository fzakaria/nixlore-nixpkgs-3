From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ctags: fix source url
Date: Sat, 02 Jun 2018 02:09:57 +0000
Message-ID: <41382.patch.04b6e6720332@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382/commits/04b6e67203321efa122a4280603835a7c25bdb2a
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream SVN appears to no longer exist:
```
svn: E170013: Unable to connect to a repository at URL 'https://ctags.svn.sourceforge.net/svnroot/ctags/trunk'
svn: E160013: '/svnroot/ctags/trunk' path not found
```

The download homepage just references the sourceforge download:
http://ctags.sourceforge.net/
which is version 5.8.
---
 pkgs/development/tools/misc/ctags/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/misc/ctags/default.nix b/pkgs/development/tools/misc/ctags/default.nix
index af40f3df20fa..06e029a9e1a7 100644
--- a/pkgs/development/tools/misc/ctags/default.nix
+++ b/pkgs/development/tools/misc/ctags/default.nix
@@ -1,19 +1,18 @@
-{ stdenv, fetchsvn, autoreconfHook }:
+{ stdenv, fetchurl, autoreconfHook }:
 
 stdenv.mkDerivation rec {
-  name = "ctags-${revision}";
-  revision = "816";
+  name = "ctags-${version}";
+  version = "5.8";
 
-  src = fetchsvn {
-    url = "https://ctags.svn.sourceforge.net/svnroot/ctags/trunk";
-    rev = revision;
-    sha256 = "0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf";
+  src = fetchurl {
+    url = "mirror://sourceforge/ctags/ctags-${version}.tar.gz";
+    sha256 = "1iwrkrpdcmzbjmrv6b8169fvw6pq8v1307mipc5rx5myr9fv8i0f";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  # don't use $T(E)MP which is set to the build directory
-  configureFlags= [ "--enable-tmpdir=/tmp" ];
+  # lregex.c:411:4: error: format not a string literal and no format arguments [-Werror=format-security]
+  hardeningDisable = [ "format" ];
 
   meta = with stdenv.lib; {
     description = "A tool for fast source code browsing (exuberant ctags)";
