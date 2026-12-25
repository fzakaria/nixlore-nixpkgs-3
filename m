From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] meowlnir: fix update script
Date: Fri, 25 Dec 2026 01:03:03 +0000
Message-ID: <607095.patch.064aeb6b6a18@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/064aeb6b6a18b61a7e2a083f47f536db190d6675
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meowlnir/package.nix |  3 +--
 pkgs/by-name/me/meowlnir/update.sh   | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/me/meowlnir/update.sh

diff --git a/pkgs/by-name/me/meowlnir/package.nix b/pkgs/by-name/me/meowlnir/package.nix
index db9a91a84e11..6bbf9daa126b 100644
--- a/pkgs/by-name/me/meowlnir/package.nix
+++ b/pkgs/by-name/me/meowlnir/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   olm,
-  nix-update-script,
   versionCheckHook,
 }:
 
@@ -26,7 +25,7 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://github.com/maunium/meowlnir";
diff --git a/pkgs/by-name/me/meowlnir/update.sh b/pkgs/by-name/me/meowlnir/update.sh
new file mode 100755
index 000000000000..6e7c5c276b2c
--- /dev/null
+++ b/pkgs/by-name/me/meowlnir/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/maunium/meowlnir/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" meowlnir
