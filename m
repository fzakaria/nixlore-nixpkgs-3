From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcouchbase: support for 2.4.1 & 2.4.4
Date: Wed, 17 Dec 2014 07:31:32 +0000
Message-ID: <5364.patch.ae0f84610b69@nixpkgs.nixlore.dev>
In-Reply-To: <5364@nixpkgs.nixlore.dev>
References: <5364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5364/commits/ae0f84610b6992a22b22ab49f3e3caf7622aa9d9
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcouchbase/2-4-1.nix          | 28 +++++++++++++++++++
 .../libraries/libcouchbase/2-4-4.nix          | 28 +++++++++++++++++++
 .../libraries/libcouchbase/default.nix        | 28 -------------------
 pkgs/top-level/all-packages.nix               |  5 +++-
 4 files changed, 60 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/libraries/libcouchbase/2-4-1.nix
 create mode 100644 pkgs/development/libraries/libcouchbase/2-4-4.nix
 delete mode 100644 pkgs/development/libraries/libcouchbase/default.nix

diff --git a/pkgs/development/libraries/libcouchbase/2-4-1.nix b/pkgs/development/libraries/libcouchbase/2-4-1.nix
new file mode 100644
index 000000000000..ad954925d191
--- /dev/null
+++ b/pkgs/development/libraries/libcouchbase/2-4-1.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, autoconf, automake, libtool,
+pkgconfig, perl, git, libevent, openssl}:
+
+stdenv.mkDerivation {
+  name = "libcouchbase-2.4.1";
+  src = fetchgit {
+    url = "https://github.com/couchbase/libcouchbase.git";
+    rev = "bd3a20f9e18a69dca199134956fd4ad3e1b80ca8";
+    sha256 = "1vqkf1a1fa6j3skyy5mwy0gapgh1mfh3gm1f7fr9ibkw1w3mbmv9";
+    leaveDotGit = true;
+  };
+
+  preConfigure = ''
+    patchShebangs ./config/
+    ./config/autorun.sh
+  '';
+
+  configureFlags = "--disable-couchbasemock";
+
+  buildInputs = [ autoconf automake libtool pkgconfig perl git libevent openssl];
+
+  meta = {
+    description = "C client library for Couchbase.";
+    homepage = "https://github.com/couchbase/libcouchbase";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/libraries/libcouchbase/2-4-4.nix b/pkgs/development/libraries/libcouchbase/2-4-4.nix
new file mode 100644
index 000000000000..841edd3dff61
--- /dev/null
+++ b/pkgs/development/libraries/libcouchbase/2-4-4.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, autoconf, automake, libtool,
+pkgconfig, perl, git, libevent, openssl}:
+
+stdenv.mkDerivation {
+  name = "libcouchbase-2.4.4";
+  src = fetchgit {
+    url = "https://github.com/couchbase/libcouchbase.git";
+    rev = "4410eebcd813844b6cd6f9c7eeb4ab3dfa2ab8ac";
+    sha256 = "02lzv5l6fvnqr2l9bqfha0pzkzlzjfddn3w5zcbjz36kw4p2p4h9";
+    leaveDotGit = true;
+  };
+
+  preConfigure = ''
+    patchShebangs ./config/
+    ./config/autorun.sh
+  '';
+
+  configureFlags = "--disable-couchbasemock";
+
+  buildInputs = [ autoconf automake libtool pkgconfig perl git libevent openssl];
+
+  meta = {
+    description = "C client library for Couchbase.";
+    homepage = "https://github.com/couchbase/libcouchbase";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
deleted file mode 100644
index 841edd3dff61..000000000000
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, fetchgit, autoconf, automake, libtool,
-pkgconfig, perl, git, libevent, openssl}:
-
-stdenv.mkDerivation {
-  name = "libcouchbase-2.4.4";
-  src = fetchgit {
-    url = "https://github.com/couchbase/libcouchbase.git";
-    rev = "4410eebcd813844b6cd6f9c7eeb4ab3dfa2ab8ac";
-    sha256 = "02lzv5l6fvnqr2l9bqfha0pzkzlzjfddn3w5zcbjz36kw4p2p4h9";
-    leaveDotGit = true;
-  };
-
-  preConfigure = ''
-    patchShebangs ./config/
-    ./config/autorun.sh
-  '';
-
-  configureFlags = "--disable-couchbasemock";
-
-  buildInputs = [ autoconf automake libtool pkgconfig perl git libevent openssl];
-
-  meta = {
-    description = "C client library for Couchbase.";
-    homepage = "https://github.com/couchbase/libcouchbase";
-    license = stdenv.lib.licenses.asl20;
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14af4411bc19..43e3e20b58a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5717,7 +5717,10 @@ let
 
   libctemplate = callPackage ../development/libraries/libctemplate { };
 
-  libcouchbase = callPackage ../development/libraries/libcouchbase { };
+  libcouchbase2_4_1 = callPackage ../development/libraries/libcouchbase/2-4-1.nix { };
+  libcouchbase2_4_4 = callPackage ../development/libraries/libcouchbase/2-4-4.nix { };
+
+  libcouchbase = libcouchbase2_4_4;
 
   libcue = callPackage ../development/libraries/libcue { };
 
