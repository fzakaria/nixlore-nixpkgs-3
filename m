From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmp: fix build on darwin
Date: Thu, 16 Jul 2015 04:12:12 +0000
Message-ID: <8851.patch.9e05441de522@nixpkgs.nixlore.dev>
In-Reply-To: <8851@nixpkgs.nixlore.dev>
References: <8851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8851/commits/9e05441de5222aa72d9e75c8b48031799f0cabfc
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/5.1.x.nix              |  8 +++++++-
 .../libraries/gmp/darwin-include-gmp-h.in.patch       | 11 +++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/gmp/darwin-include-gmp-h.in.patch

diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
index e9495b796dd2..261a41ecd4fc 100644
--- a/pkgs/development/libraries/gmp/5.1.x.nix
+++ b/pkgs/development/libraries/gmp/5.1.x.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, m4, cxx ? true, withStatic ? false }:
 
-with { inherit (stdenv.lib) optional; };
+with { inherit (stdenv.lib) optional; inherit (stdenv.lib) optionals; };
 
 stdenv.mkDerivation (rec {
   name = "gmp-5.1.3";
@@ -12,6 +12,12 @@ stdenv.mkDerivation (rec {
 
   nativeBuildInputs = [ m4 ];
 
+  # In later versions of Xcode, we need to include stddef.h or some symbols
+  # won't be defined.
+  patches = stdenv.lib.optionals stdenv.isDarwin [
+    ./darwin-include-gmp-h.in.patch
+  ];
+
   configureFlags =
     # Build a "fat binary", with routines for several sub-architectures
     # (x86), except on Solaris where some tests crash with "Memory fault".
diff --git a/pkgs/development/libraries/gmp/darwin-include-gmp-h.in.patch b/pkgs/development/libraries/gmp/darwin-include-gmp-h.in.patch
new file mode 100644
index 000000000000..1f639be17455
--- /dev/null
+++ b/pkgs/development/libraries/gmp/darwin-include-gmp-h.in.patch
@@ -0,0 +1,11 @@
+--- a/gmp-h.in
++++ b/gmp-h.in.new
+@@ -21,6 +21,8 @@ along with the GNU MP Library.  If not, see http://www.gnu.org/licenses/.  */
+ 
+ #ifndef __GMP_H__
+ 
++#include <stddef.h>
++
+ #if defined (__cplusplus)
+ #include <iosfwd>   /* for std::istream, std::ostream, std::string */
+ #include <cstdio>
