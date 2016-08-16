From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] Initial version of nixBufferBuilders.withPackages.
Date: Tue, 16 Aug 2016 22:20:15 +0000
Message-ID: <17783.patch.50e3737c1af2@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/50e3737c1af2f28fad9e0a246abcba5f83724a2a
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds elisp to setup an emacs buffer with the packages given
available. See shlevy/nix-buffer for more information.

Currently only modifies $PATH.

(cherry picked from commit 05c132486d8cfae600bbfe8c9ac5d799b298afed)
---
 pkgs/build-support/emacs/buffer.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/build-support/emacs/buffer.nix

diff --git a/pkgs/build-support/emacs/buffer.nix b/pkgs/build-support/emacs/buffer.nix
new file mode 100644
index 000000000000..2f7f536d5e75
--- /dev/null
+++ b/pkgs/build-support/emacs/buffer.nix
@@ -0,0 +1,20 @@
+# Functions to build elisp files to locally configure emcas buffers.
+# See https://github.com/shlevy/nix-buffer
+
+{ runCommand }:
+
+{
+  withPackages = pkgs: runCommand "dir-locals.el" { inherit pkgs; } ''
+    echo        "(make-local-variable 'process-environment)" >> $out
+    echo        "(setenv \"PATH\" (concat" >> $out
+    for pkg in $pkgs; do
+      echo        "                \"$pkg/bin:$pkg/sbin\"" >> $out
+    done
+    echo          "                (getenv \"PATH\")))" >> $out
+    echo -n       "(setq-local exec-path (append '(" >> $out
+    for pkg in $pkgs; do
+      echo -en  "\n                                \"$pkg/bin\" \"$pkg/sbin\"" >> $out
+    done
+    echo -e   ")\\n                              exec-path))" >> $out
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1ea7ce3c743..8a3d9eabe6d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -285,6 +285,8 @@ in
       inherit kernel rootModules allowMissing;
     };
 
+  nixBufferBuilders = import ../build-support/emacs/buffer.nix { inherit (pkgs) runCommand; };
+
   pathsFromGraph = ../build-support/kernel/paths-from-graph.pl;
 
   srcOnly = args: callPackage ../build-support/src-only args;
