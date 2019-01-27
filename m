From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] git-town: init at 7.2.0 change to full build process
Date: Sun, 27 Jan 2019 21:37:09 +0000
Message-ID: <54732.patch.be5694c65261@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/be5694c652611cc621222b5757e1565f84740f40
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix  | 11 ++++++++---
 pkgs/tools/misc/git-town/install.bash | 17 +++++++++++++++--
 pkgs/tools/misc/git-town/sha.nix      |  2 +-
 pkgs/tools/misc/git-town/version.nix  |  1 +
 4 files changed, 25 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/tools/misc/git-town/version.nix

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index 6de401928752..f3428f046b57 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -1,12 +1,17 @@
-let sha_hash = (import ./sha.nix); in
+let 
+  sha_hash = (import ./sha.nix);
+  version = (import ./version.nix);
+in
 
-{ stdenv, fetchurl, git }:
+{ stdenv, fetchurl, go}:
 
   stdenv.mkDerivation { 
     name = "git-town-7.2.0";
     builder = ./install.bash;
     src = fetchurl {
-      url = https://github.com/Originate/git-town/releases/download/v7.2.0/git-town-linux-amd64;
+      url = https://github.com/Originate/git-town/archive/v7.2.0.tar.gz;
       sha256 = sha_hash;
     };
+    go = go;
+    version = version;
   }
\ No newline at end of file
diff --git a/pkgs/tools/misc/git-town/install.bash b/pkgs/tools/misc/git-town/install.bash
index 863bc02732ce..883582f27cc9 100755
--- a/pkgs/tools/misc/git-town/install.bash
+++ b/pkgs/tools/misc/git-town/install.bash
@@ -2,6 +2,19 @@
 
 source $stdenv/setup
 
-mv $src git-town
+export PATH=$go/bin:$PATH
+mkdir -p go/src/github.com/Originate
+mkdir -p go/bin
+
+export GOPATH=`pwd`/go
+
+tar xf $src
+mv git-town-$version $GOPATH/src/github.com/Originate/git-town
+
+cd $GOPATH/src/github.com/Originate/git-town
+
+# make setup
+make build
+
 mkdir -p $out/bin
-install -m 0555 git-town $out/bin
\ No newline at end of file
+install -m 0555 $GOPATH/bin/git-town $out/bin
\ No newline at end of file
diff --git a/pkgs/tools/misc/git-town/sha.nix b/pkgs/tools/misc/git-town/sha.nix
index 6cb0f242bfc3..f747afd3074b 100644
--- a/pkgs/tools/misc/git-town/sha.nix
+++ b/pkgs/tools/misc/git-town/sha.nix
@@ -1 +1 @@
-"18030f459963e859e1ae598098735e79fd289caa435dbf1446a7185b6aa28c67"
\ No newline at end of file
+"00zim9fp90bfpvagyq6di3s6v7f97azcrpxm8879ccj3jl8ysqh4"
\ No newline at end of file
diff --git a/pkgs/tools/misc/git-town/version.nix b/pkgs/tools/misc/git-town/version.nix
new file mode 100644
index 000000000000..95d0f246b65e
--- /dev/null
+++ b/pkgs/tools/misc/git-town/version.nix
@@ -0,0 +1 @@
+"7.2.0"
\ No newline at end of file
