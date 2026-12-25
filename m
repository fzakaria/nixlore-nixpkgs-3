From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] mautrix-gmessages: fix update script
Date: Fri, 25 Dec 2026 01:02:55 +0000
Message-ID: <607095.patch.13de9dec4263@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/13de9dec426306326f0456a32239423dde9e9778
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gmessages/package.nix |  3 +--
 pkgs/by-name/ma/mautrix-gmessages/update.sh   | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-gmessages/update.sh

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index 3ba6f8296b5c..76f082f21443 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   testers,
   mautrix-gmessages,
 }:
@@ -31,7 +30,7 @@ buildGoModule (finalAttrs: {
   doCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
     tests.version = testers.testVersion {
       package = mautrix-gmessages;
       version = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ma/mautrix-gmessages/update.sh b/pkgs/by-name/ma/mautrix-gmessages/update.sh
new file mode 100755
index 000000000000..9a816501c6c4
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-gmessages/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/gmessages/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-gmessages
