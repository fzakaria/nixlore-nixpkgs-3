From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a function "fetchdir"
Date: Sat, 10 May 2014 14:21:11 +0000
Message-ID: <2600.patch.c3e25e688fb1@nixpkgs.nixlore.dev>
In-Reply-To: <2600@nixpkgs.nixlore.dev>
References: <2600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2600/commits/c3e25e688fb109906857dd4ec5622acca933ccd9
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function copies the source directory for building.
This is useful if the source is stored in plain directory, not stored in
archive form.

This is implemented similar to fetchfile.
---
 pkgs/build-support/fetchdir/builder.sh  | 11 +++++++++++
 pkgs/build-support/fetchdir/default.nix |  8 ++++++++
 pkgs/top-level/all-packages.nix         |  4 ++++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/build-support/fetchdir/builder.sh
 create mode 100644 pkgs/build-support/fetchdir/default.nix

diff --git a/pkgs/build-support/fetchdir/builder.sh b/pkgs/build-support/fetchdir/builder.sh
new file mode 100644
index 000000000000..c8fb172f583d
--- /dev/null
+++ b/pkgs/build-support/fetchdir/builder.sh
@@ -0,0 +1,11 @@
+source $stdenv/setup
+
+echo "copying $pathname into $out..."
+
+cp -r "$pathname" "$out" || exit 1
+
+actual=$(nix-hash --type md5 $out | cut -c1-32)
+if test "$actual" != "$md5"; then
+    echo "hash is $actual, expected $md5"
+    exit 1
+fi
diff --git a/pkgs/build-support/fetchdir/default.nix b/pkgs/build-support/fetchdir/default.nix
new file mode 100644
index 000000000000..60187b54c4ee
--- /dev/null
+++ b/pkgs/build-support/fetchdir/default.nix
@@ -0,0 +1,8 @@
+{stdenv, nix}: {pathname, md5}: stdenv.mkDerivation {
+  name = baseNameOf (toString pathname);
+  buildInputs = [ nix ];
+  builder = ./builder.sh;
+  pathname = pathname;
+  md5 = md5;
+  id = md5;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fa278924b6a..9f7c403ca748 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -299,6 +299,10 @@ let
     inherit stdenv darcs nix;
   };
 
+  fetchdir = import ../build-support/fetchdir {
+    inherit stdenv nix;
+  };
+
   fetchgit = import ../build-support/fetchgit {
     inherit stdenv git cacert;
   };
