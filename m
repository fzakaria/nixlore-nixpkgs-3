From: "qqvoil" <voilthuman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/74] hyprshot: fix clipboard wipe and notification on cancelled selection
Date: Thu, 31 Dec 2026 04:00:48 +0000
Message-ID: <609704.patch.ff70034768a8@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/ff70034768a8d5a627942c75da2a11c306ee8146
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When selection is cancelled via Escape in slurp, geometry is empty. Previously, save_geometry would still execute, piping empty output to wl-copy which cleared the clipboard, and triggering a false 'Screenshot saved' notification.

Upstream PR: https://github.com/Gustash/Hyprshot/pull/156
Fixes: https://github.com/Gustash/Hyprshot/issues/79
---
 .../hyprshot/fix-cancel-clipboard-wipe.patch  | 46 +++++++++++++++++++
 pkgs/by-name/hy/hyprshot/package.nix          |  6 +++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprshot/fix-cancel-clipboard-wipe.patch

diff --git a/pkgs/by-name/hy/hyprshot/fix-cancel-clipboard-wipe.patch b/pkgs/by-name/hy/hyprshot/fix-cancel-clipboard-wipe.patch
new file mode 100644
index 000000000000..b838d682e5ac
--- /dev/null
+++ b/pkgs/by-name/hy/hyprshot/fix-cancel-clipboard-wipe.patch
@@ -0,0 +1,46 @@
+From ceefa2ae488656548574a94bb4562e0e126bf448 Mon Sep 17 00:00:00 2001
+From: qqvoil <voilthuman@gmail.com>
+Date: Wed, 28 Oct 2026 21:04:27 +0300
+Subject: [PATCH] fix: prevent clipboard wipe and false notification on
+ cancelled selection
+
+When selection is cancelled via Escape in slurp, geometry is empty.
+Previously, save_geometry would still execute, piping empty output to
+wl-copy which cleared the clipboard, and triggering a false 'Screenshot saved'
+notification.
+
+- In trim(): return early if input geometry is empty to prevent generating
+  malformed ', x' geometry.
+- In save_geometry(): exit early if geometry is empty, unfreezing the screen
+  immediately if --freeze was active.
+---
+ hyprshot | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/hyprshot b/hyprshot
+index 0fb976f..b477ca5 100755
+--- a/hyprshot
++++ b/hyprshot
+@@ -63,6 +63,10 @@ function send_notification() {
+ }
+ 
+ function trim() {
++    if [ -z "${1}" ]; then
++        return 0
++    fi
++
+     Print "Geometry: %s\n" "${1}"
+     local geometry="${1}"
+     local xy_str=$(echo "${geometry}" | cut -d' ' -f1)
+@@ -110,6 +114,11 @@ function save_geometry() {
+     local geometry="${1}"
+     local output=""
+ 
++    if [ -z "${geometry}" ]; then
++        [ $FREEZE -eq 1 ] && pkill hyprpicker
++        return 0
++    fi
++
+     if [ $RAW -eq 1 ]; then
+         grim -g "${geometry}" -
+         return 0
diff --git a/pkgs/by-name/hy/hyprshot/package.nix b/pkgs/by-name/hy/hyprshot/package.nix
index 67f4bc885b77..bdf72749878c 100644
--- a/pkgs/by-name/hy/hyprshot/package.nix
+++ b/pkgs/by-name/hy/hyprshot/package.nix
@@ -24,6 +24,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-9taTmV357cWglMGuN3NLq3bfNneFthwV6y+Ml4qEeHA=";
   };
 
+  patches = [
+    # Fix clipboard wipe and false notification on cancelled selection
+    # https://github.com/Gustash/Hyprshot/pull/156
+    ./fix-cancel-clipboard-wipe.patch
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
