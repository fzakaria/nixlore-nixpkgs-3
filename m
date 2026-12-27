From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proton-bin-update-script: support updating extra attributes
Date: Sun, 27 Dec 2026 02:16:09 +0000
Message-ID: <607862.patch.a505609f908b@nixpkgs.nixlore.dev>
In-Reply-To: <607862@nixpkgs.nixlore.dev>
References: <607862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607862/commits/a505609f908b469b14078632a3b387ce21f9099e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/proton/update-script.nix | 27 ++++++++++++---------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/proton/update-script.nix b/pkgs/build-support/proton/update-script.nix
index 0738f9e387f6..6d407fe7aa57 100644
--- a/pkgs/build-support/proton/update-script.nix
+++ b/pkgs/build-support/proton/update-script.nix
@@ -6,7 +6,10 @@
   common-updater-scripts,
 }:
 
-{ latestVersionCommand }:
+{
+  latestVersionCommand,
+  extraAttrs ? [ ],
+}:
 
 writeShellScript "proton-bin-update-script" ''
   set -euo pipefail
@@ -31,15 +34,17 @@ writeShellScript "proton-bin-update-script" ''
     exit 0
   fi
 
-  for system in $(nix-instantiate --eval --json -A "$attr.meta.platforms" | jq -r '.[]'); do
-    case "$system" in
-      x86_64-linux) crossAttr=gnu64 ;;
-      aarch64-linux) crossAttr=aarch64-multiplatform ;;
-      *)
-        echo "$attr: don't know how to update the src for $system" >&2
-        exit 1
-        ;;
-    esac
-    update-source-version "pkgsCross.$crossAttr.$attr" "$version" --ignore-same-version
+  for attr in "$attr" ${lib.escapeShellArgs extraAttrs}; do
+    for system in $(nix-instantiate --eval --json -A "$attr.meta.platforms" | jq -r '.[]'); do
+      case "$system" in
+        x86_64-linux) crossAttr=gnu64 ;;
+        aarch64-linux) crossAttr=aarch64-multiplatform ;;
+        *)
+          echo "$attr: don't know how to update the src for $system" >&2
+          exit 1
+          ;;
+      esac
+      update-source-version "pkgsCross.$crossAttr.$attr" "$version" --ignore-same-version
+    done
   done
 ''
