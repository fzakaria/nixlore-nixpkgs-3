From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages: fix update.sh
Date: Tue, 10 Mar 2020 09:11:35 +0000
Message-ID: <82228.patch.d8e7444f3b47@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228/commits/d8e7444f3b47bdd5a01c9cc33f95ef46fed145ad
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous version was total broken since paths were computed wrong.
Since we rely on relatives paths we cannot run node2nix outside of nixpkgs.
---
 pkgs/development/node-packages/generate.sh      | 17 +++++++----------
 .../node-packages/shell-generate.nix            |  9 ---------
 2 files changed, 7 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/node-packages/shell-generate.nix

diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
index 3b1626f9afb3..15456a90b5a8 100755
--- a/pkgs/development/node-packages/generate.sh
+++ b/pkgs/development/node-packages/generate.sh
@@ -1,15 +1,12 @@
 #!/usr/bin/env nix-shell
-#! nix-shell shell-generate.nix -i bash
+#! nix-shell -p bash -p nodePackages.node2nix -i bash
 set -eu -o pipefail
 
-cd "$NODE_NIXPKGS_PATH/pkgs/development/node-packages"
-rm -f ./node-env.nix
+rm -f node-env.nix
 for version in 10 12 13; do
-    tmpdir=$(mktemp -d)
-    node2nix --nodejs-$version -i node-packages-v$version.json -o $tmpdir/node-packages-v$version.nix -c $tmpdir/composition-v$version.nix
-    if [ $? -eq 0 ]; then
-        mv $tmpdir/node-packages-v$version.nix .
-        mv $tmpdir/composition-v$version.nix .
-    fi
+  node2nix \
+    "--nodejs-$version" \
+    -i "node-packages-v${version}.json" \
+    -o "node-packages-v${version}.nix" \
+    -c "composition-v${version}.nix"
 done
-cd -
diff --git a/pkgs/development/node-packages/shell-generate.nix b/pkgs/development/node-packages/shell-generate.nix
deleted file mode 100644
index 0ca5d494e564..000000000000
--- a/pkgs/development/node-packages/shell-generate.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ nixpkgs ? import ../../.. {} }:
-with nixpkgs;
-mkShell {
-  buildInputs = [
-    bash nodePackages.node2nix
-  ];
-  NODE_NIXPKGS_PATH = toString ./.;
-}
-
