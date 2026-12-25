From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] mautrix-gvoice: fix update script
Date: Fri, 25 Dec 2026 01:02:56 +0000
Message-ID: <607095.patch.e45846417890@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/e458464178905353283cb9f8c3b6a27522cbe88b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gvoice/package.nix | 11 ++++++++---
 pkgs/by-name/ma/mautrix-gvoice/update.sh   | 16 ++++++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-gvoice/update.sh

diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
index 241bf3917805..38648466cacc 100644
--- a/pkgs/by-name/ma/mautrix-gvoice/package.nix
+++ b/pkgs/by-name/ma/mautrix-gvoice/package.nix
@@ -2,14 +2,19 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-gvoice";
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
     homepage = "https://github.com/mautrix/gvoice";
diff --git a/pkgs/by-name/ma/mautrix-gvoice/update.sh b/pkgs/by-name/ma/mautrix-gvoice/update.sh
new file mode 100755
index 000000000000..dac6d7575b14
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-gvoice/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/gvoice/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-gvoice
