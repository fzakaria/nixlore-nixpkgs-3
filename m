From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] mautrix-gmessages: fix update script
Date: Fri, 25 Dec 2026 01:02:55 +0000
Message-ID: <607095.patch.b89286649e02@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/b89286649e0210c48e255740d74d01e0935cb20d
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 11 ++++++++---
 pkgs/by-name/ma/mautrix-gmessages/update.sh   | 16 ++++++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-gmessages/update.sh

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index 3ba6f8296b5c..fa6011f81fa9 100644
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
@@ -10,7 +9,13 @@
 buildGoModule (finalAttrs: {
   pname = "mautrix-gmessages";
   version = "26.12";
-  tag = "v0.2612.0";
+  tag =
+    let
+      parts = lib.splitString "." finalAttrs.version;
+    in
+    "v0.${builtins.elemAt parts 0}${builtins.elemAt parts 1}.${
+      if builtins.length parts == 2 then "0" else builtins.elemAt parts 2
+    }";
 
   src = fetchFromGitHub {
     owner = "mautrix";
@@ -31,7 +36,7 @@ buildGoModule (finalAttrs: {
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
