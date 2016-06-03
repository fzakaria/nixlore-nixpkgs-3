From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] man-db: build on Darwin
Date: Fri, 03 Jun 2016 17:50:41 +0000
Message-ID: <15961.patch.dde92e15b69f@nixpkgs.nixlore.dev>
In-Reply-To: <15961@nixpkgs.nixlore.dev>
References: <15961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15961/commits/dde92e15b69f3eba1278ae7d25d2ff161f89f119
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/man-db/darwin-add-windows-include.patch    |  8 ++++++++
 pkgs/tools/misc/man-db/default.nix                  | 13 ++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/misc/man-db/darwin-add-windows-include.patch

diff --git a/pkgs/tools/misc/man-db/darwin-add-windows-include.patch b/pkgs/tools/misc/man-db/darwin-add-windows-include.patch
new file mode 100644
index 000000000000..914064403c9a
--- /dev/null
+++ b/pkgs/tools/misc/man-db/darwin-add-windows-include.patch
@@ -0,0 +1,8 @@
+--- /dev/null
++++ b/windows.h
+@@ -0,0 +1,5 @@
++typedef intptr_t;
++#define INVALID_HANDLE_VALUE -1
++#ifndef POSIX_FADV_WILLNEED
++#define POSIX_FADV_WILLNEED 0x02
++#endif
diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 825921327e16..aaabb3129976 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -8,6 +8,17 @@ stdenv.mkDerivation rec {
     sha256 = "056a3il7agfazac12yggcg4gf412yq34k065im0cpfxbcw6xskaw";
   };
 
+  preConfigure = stdenv.lib.optional stdenv.isDarwin ''
+    export CFLAGS="-Wl,-flat_namespace,-undefined,suppress -Iwindows.h"
+  '';
+
+  postConfigure = stdenv.lib.optional stdenv.isDarwin ''
+    # Check for posix_fadvise might return false positive.
+    sed -e 's|#define HAVE_POSIX_FADVISE 1|/* #undef HAVE_POSIX_FADVISE */|' -i config.h
+  '';
+
+  patches = stdenv.lib.optional stdenv.isDarwin ./darwin-add-windows-include.patch;
+
   outputs = [ "out" "doc" ];
   outputMan = "out"; # users will want `man man` to work
 
@@ -30,7 +41,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = ! stdenv.isDarwin;
 
   meta = with stdenv.lib; {
     homepage = "http://man-db.nongnu.org";
