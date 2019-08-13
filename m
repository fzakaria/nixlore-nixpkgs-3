From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autogen: fix build reproducibility issues
Date: Tue, 13 Aug 2019 04:57:09 +0000
Message-ID: <66552.patch.c3a310dae1e7@nixpkgs.nixlore.dev>
In-Reply-To: <66552@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552/commits/c3a310dae1e77b8e6e5a2846005112011655349a
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autogen/default.nix     |  9 ++++++++-
 .../tools/misc/autogen/libopts-r13y.patch           | 13 +++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/misc/autogen/libopts-r13y.patch

diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
index ff5ce659d2e1..6cc118f638f9 100644
--- a/pkgs/development/tools/misc/autogen/default.nix
+++ b/pkgs/development/tools/misc/autogen/default.nix
@@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
     url = "mirror://gnu/autogen/rel${version}/autogen-${version}.tar.xz";
     sha256 = "1n5zq4872sakvz9c7ncsdcfp0z8rsybsxvbmhkpbd19ii0pacfxy";
   };
+  patches = [ ./libopts-r13y.patch ];
 
   outputs = [ "bin" "dev" "lib" "out" "man" "info" ];
 
@@ -19,7 +20,13 @@ stdenv.mkDerivation rec {
     guile libxml2
   ];
 
-  configureFlags = stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+  configureFlags = [
+    # For build reproducibility: autogen's ./configure measures how long it
+    # takes to run some part of the configure script, and uses that as a
+    # timeout for command execution within its final binary. Hardcode it to 10s
+    # instead.
+    "--enable-timeout=10"
+  ] ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "--with-libxml2=${libxml2.dev}"
     "--with-libxml2-cflags=-I${libxml2.dev}/include/libxml2"
     # the configure check for regcomp wants to run a host program
diff --git a/pkgs/development/tools/misc/autogen/libopts-r13y.patch b/pkgs/development/tools/misc/autogen/libopts-r13y.patch
new file mode 100644
index 000000000000..e201c3adb9d6
--- /dev/null
+++ b/pkgs/development/tools/misc/autogen/libopts-r13y.patch
@@ -0,0 +1,13 @@
+--- a/pkg/libopts/mklibsrc.sh     2019-08-13 06:43:38.670875866 +0200
++++ b/pkg/libopts/mklibsrc.sh     2019-08-13 06:42:08.046283976 +0200
+@@ -113,7 +113,8 @@
+ cd ..
+ echo ! cd `pwd`
+ echo ! tar cvf ${tag}.${sfx} ${tag}
+-tar cvf - ${tag} | $gz > ${top_builddir}/autoopts/${tag}.${sfx}
++tar --sort=name --mtime=0 cvf - ${tag} \
++  | $gz > ${top_builddir}/autoopts/${tag}.${sfx}
+ rm -rf ${tag}
+ 
+ ## Local Variables:
+
