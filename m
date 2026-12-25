From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] mautrix-twitter: fix update script
Date: Fri, 25 Dec 2026 01:03:00 +0000
Message-ID: <607095.patch.f0b04fa0e82d@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/f0b04fa0e82d43042f962b143d8a0bfa808d2934
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-twitter/package.nix | 11 ++++++++---
 pkgs/by-name/ma/mautrix-twitter/update.sh   | 16 ++++++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-twitter/update.sh

diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
index 65b1fea76793..ce48f836a84d 100644
--- a/pkgs/by-name/ma/mautrix-twitter/package.nix
+++ b/pkgs/by-name/ma/mautrix-twitter/package.nix
@@ -2,14 +2,19 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-twitter";
-  tag = "v0.2612.0";
   version = "26.12";
+  tag =
+    let
+      parts = lib.splitString "." finalAttrs.version;
+    in
+    "v0.${builtins.elemAt parts 0}${builtins.elemAt parts 1}.${
+      if builtins.length parts == 2 then "0" else builtins.elemAt parts 2
+    }";
 
   __structuredAttrs = true;
 
@@ -32,7 +37,7 @@ buildGoModule (finalAttrs: {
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
