From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] sabnzbd: sort release tags by version
Date: Fri, 27 Nov 2026 19:39:23 +0000
Message-ID: <594319.patch.1cbb51916c68@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/1cbb51916c6857a5e1b6c7231ba4a4defbce0f87
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numeric sorting picks 5.1.9 over 5.1.10.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 pkgs/by-name/sa/sabnzbd/update.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/update.sh b/pkgs/by-name/sa/sabnzbd/update.sh
index fbf022939d1c..84f4672844fa 100755
--- a/pkgs/by-name/sa/sabnzbd/update.sh
+++ b/pkgs/by-name/sa/sabnzbd/update.sh
@@ -1,11 +1,16 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix common-updater-scripts gnugrep
+#!nix-shell -i bash -p nix common-updater-scripts coreutils gnugrep
 
 # shellcheck shell=bash
 
 set -euo pipefail
 
-latestVersion=$(list-git-tags --url=https://github.com/sabnzbd/sabnzbd | grep -E '^[0-9.]+$' | sort --reverse --numeric-sort | head -n 1)
+latestVersion=$(
+    list-git-tags --url=https://github.com/sabnzbd/sabnzbd |
+        grep -E '^[0-9.]+$' |
+        sort -V |
+        tail -n 1
+)
 update-source-version sabnzbd "$latestVersion"
 
 # SABnzbd disables downloads if the sabctools major or minor version differs.
