From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] mautrix-linkedin: fix update script
Date: Fri, 25 Dec 2026 01:02:57 +0000
Message-ID: <607095.patch.01606fd2c952@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/01606fd2c952744e5241baf01e9e1150ddc06609
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 11 ++++++++---
 pkgs/by-name/ma/mautrix-linkedin/update.sh   | 16 ++++++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-linkedin/update.sh

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
index 18e27a03c695..3ab6cb8fe4cc 100644
--- a/pkgs/by-name/ma/mautrix-linkedin/package.nix
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -2,14 +2,19 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-linkedin";
-  tag = "v0.2611.0";
   version = "26.11";
+  tag =
+    let
+      parts = lib.splitString "." finalAttrs.version;
+    in
+    "v0.${builtins.elemAt parts 0}${builtins.elemAt parts 1}.${
+      if builtins.length parts == 2 then "0" else builtins.elemAt parts 2
+    }";
 
   __structuredAttrs = true;
 
@@ -35,7 +40,7 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://github.com/mautrix/linkedin";
diff --git a/pkgs/by-name/ma/mautrix-linkedin/update.sh b/pkgs/by-name/ma/mautrix-linkedin/update.sh
new file mode 100755
index 000000000000..be370d2fd37e
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-linkedin/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/linkedin/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-linkedin
