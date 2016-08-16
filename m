From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] nixBufferBuilders.withPackages: Make more legible, special-case proof-general.
Date: Tue, 16 Aug 2016 22:20:23 +0000
Message-ID: <17783.patch.cb9b3110253a@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/cb9b3110253a65a00d3f5d35ae87e18e197f85ef
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some bigger changes coming, but thought I'd push this first...

(cherry picked from commit b04cdae902398aa76fb81a0470e18fd527c6ba3d)
---
 pkgs/build-support/emacs/buffer.nix | 31 ++++++++++++++++-------------
 pkgs/top-level/all-packages.nix     |  2 +-
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/emacs/buffer.nix b/pkgs/build-support/emacs/buffer.nix
index 2f7f536d5e75..5632eae944c0 100644
--- a/pkgs/build-support/emacs/buffer.nix
+++ b/pkgs/build-support/emacs/buffer.nix
@@ -1,20 +1,23 @@
 # Functions to build elisp files to locally configure emcas buffers.
 # See https://github.com/shlevy/nix-buffer
 
-{ runCommand }:
+{ lib, writeText }:
 
 {
-  withPackages = pkgs: runCommand "dir-locals.el" { inherit pkgs; } ''
-    echo        "(make-local-variable 'process-environment)" >> $out
-    echo        "(setenv \"PATH\" (concat" >> $out
-    for pkg in $pkgs; do
-      echo        "                \"$pkg/bin:$pkg/sbin\"" >> $out
-    done
-    echo          "                (getenv \"PATH\")))" >> $out
-    echo -n       "(setq-local exec-path (append '(" >> $out
-    for pkg in $pkgs; do
-      echo -en  "\n                                \"$pkg/bin\" \"$pkg/sbin\"" >> $out
-    done
-    echo -e   ")\\n                              exec-path))" >> $out
-  '';
+  withPackages = pkgs: let
+      coqs = builtins.filter (x: (builtins.parseDrvName x.name).name == "coq") pkgs;
+      coq = builtins.head coqs;
+      pg-setup = if builtins.length coqs == 0 then "" else ''
+        (setq-local coq-prog-name "${coq}/bin/coqtop")
+        (setq-local coq-dependency-analyzer "${coq}/bin/coqdep")
+        (setq-local coq-compiler "${coq}/bin/coqc")
+	(setq-local coq-library-directory (get-coq-library-directory))
+	(coq-prog-args)
+      '';
+    in writeText "dir-locals.el" ''
+      (make-local-variable 'process-environment)
+      (setenv "PATH" (concat "${lib.makeSearchPath "bin" pkgs}:" (getenv "PATH")))
+      (setq-local exec-path (append '(${builtins.concatStringsSep " " (map (p: "\"${p}/bin\"") pkgs)}) exec-path))
+      ${pg-setup}
+    '';
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a3d9eabe6d7..b89e48a4f4f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -285,7 +285,7 @@ in
       inherit kernel rootModules allowMissing;
     };
 
-  nixBufferBuilders = import ../build-support/emacs/buffer.nix { inherit (pkgs) runCommand; };
+  nixBufferBuilders = import ../build-support/emacs/buffer.nix { inherit (pkgs) lib writeText; };
 
   pathsFromGraph = ../build-support/kernel/paths-from-graph.pl;
 
