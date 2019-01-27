From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] git-town: init at 7.2.0 add git-town package derivation
Date: Sun, 27 Jan 2019 21:37:08 +0000
Message-ID: <54732.patch.5929a6329179@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/5929a6329179a8f32f44283f42387fcededd8d04
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix  | 12 ++++++++++++
 pkgs/tools/misc/git-town/install.bash |  7 +++++++
 pkgs/tools/misc/git-town/sha.nix      |  1 +
 pkgs/top-level/all-packages.nix       |  2 ++
 4 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/misc/git-town/default.nix
 create mode 100755 pkgs/tools/misc/git-town/install.bash
 create mode 100644 pkgs/tools/misc/git-town/sha.nix

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
new file mode 100644
index 000000000000..6de401928752
--- /dev/null
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -0,0 +1,12 @@
+let sha_hash = (import ./sha.nix); in
+
+{ stdenv, fetchurl, git }:
+
+  stdenv.mkDerivation { 
+    name = "git-town-7.2.0";
+    builder = ./install.bash;
+    src = fetchurl {
+      url = https://github.com/Originate/git-town/releases/download/v7.2.0/git-town-linux-amd64;
+      sha256 = sha_hash;
+    };
+  }
\ No newline at end of file
diff --git a/pkgs/tools/misc/git-town/install.bash b/pkgs/tools/misc/git-town/install.bash
new file mode 100755
index 000000000000..863bc02732ce
--- /dev/null
+++ b/pkgs/tools/misc/git-town/install.bash
@@ -0,0 +1,7 @@
+#!/bin/bash
+
+source $stdenv/setup
+
+mv $src git-town
+mkdir -p $out/bin
+install -m 0555 git-town $out/bin
\ No newline at end of file
diff --git a/pkgs/tools/misc/git-town/sha.nix b/pkgs/tools/misc/git-town/sha.nix
new file mode 100644
index 000000000000..6cb0f242bfc3
--- /dev/null
+++ b/pkgs/tools/misc/git-town/sha.nix
@@ -0,0 +1 @@
+"18030f459963e859e1ae598098735e79fd289caa435dbf1446a7185b6aa28c67"
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 183259126092..46ef6337e771 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -749,6 +749,8 @@ in
 
   git-fire = callPackage ../tools/misc/git-fire { };
 
+  git-town = callPackage ../tools/misc/git-town { };
+
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
 
   gitless = callPackage ../applications/version-management/gitless { };
