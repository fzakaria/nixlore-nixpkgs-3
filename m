From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Continue using SVN trunk release instead of abandonded official release
Date: Sat, 02 Jun 2018 02:09:58 +0000
Message-ID: <41382.patch.9670e19837ed@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382/commits/9670e19837ed9a3ecb4bc501963edf3d2310b3f4
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ctags/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/ctags/default.nix b/pkgs/development/tools/misc/ctags/default.nix
index 06e029a9e1a7..86136084d840 100644
--- a/pkgs/development/tools/misc/ctags/default.nix
+++ b/pkgs/development/tools/misc/ctags/default.nix
@@ -1,18 +1,19 @@
-{ stdenv, fetchurl, autoreconfHook }:
+{ stdenv, fetchsvn, autoreconfHook }:
 
 stdenv.mkDerivation rec {
-  name = "ctags-${version}";
-  version = "5.8";
+  name = "ctags-${revision}";
+  revision = "816";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/ctags/ctags-${version}.tar.gz";
-    sha256 = "1iwrkrpdcmzbjmrv6b8169fvw6pq8v1307mipc5rx5myr9fv8i0f";
+  src = fetchsvn {
+    url = https://svn.code.sf.net/p/ctags/code/trunk;
+    rev = revision;
+    sha256 = "0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  # lregex.c:411:4: error: format not a string literal and no format arguments [-Werror=format-security]
-  hardeningDisable = [ "format" ];
+  # don't use $T(E)MP which is set to the build directory
+  configureFlags= [ "--enable-tmpdir=/tmp" ];
 
   meta = with stdenv.lib; {
     description = "A tool for fast source code browsing (exuberant ctags)";
