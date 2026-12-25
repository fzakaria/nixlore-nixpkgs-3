From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] mautrix-slack: fix update script
Date: Fri, 25 Dec 2026 01:02:59 +0000
Message-ID: <607095.patch.38c8764605e6@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/38c8764605e6b67d2119d3817b43d8a2802d8d23
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-slack/package.nix |  3 +--
 pkgs/by-name/ma/mautrix-slack/update.sh   | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-slack/update.sh

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index ceceaa56f900..fe3655653ac2 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   versionCheckHook,
   testers,
   mautrix-slack,
@@ -38,7 +37,7 @@ buildGoModule (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
     tests.version = testers.testVersion {
       package = mautrix-slack;
       version = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ma/mautrix-slack/update.sh b/pkgs/by-name/ma/mautrix-slack/update.sh
new file mode 100755
index 000000000000..73cfdb5d2b47
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-slack/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/slack/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-slack
