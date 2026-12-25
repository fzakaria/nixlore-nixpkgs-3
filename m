From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] mautrix-twitter: fix update script
Date: Fri, 25 Dec 2026 01:03:00 +0000
Message-ID: <607095.patch.279ec317ffe2@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/279ec317ffe2f23456bdf67e627dd2b2ddc06320
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-twitter/package.nix |  3 +--
 pkgs/by-name/ma/mautrix-twitter/update.sh   | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-twitter/update.sh

diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
index 65b1fea76793..f82a460d7091 100644
--- a/pkgs/by-name/ma/mautrix-twitter/package.nix
+++ b/pkgs/by-name/ma/mautrix-twitter/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   versionCheckHook,
 }:
 
@@ -32,7 +31,7 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://github.com/mautrix/twitter";
diff --git a/pkgs/by-name/ma/mautrix-twitter/update.sh b/pkgs/by-name/ma/mautrix-twitter/update.sh
new file mode 100755
index 000000000000..82c1cc16d08b
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-twitter/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/twitter/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-twitter
