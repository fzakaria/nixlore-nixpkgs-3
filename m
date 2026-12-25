From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] mautrix-whatsapp: fix update script
Date: Fri, 25 Dec 2026 01:03:01 +0000
Message-ID: <607095.patch.53f591b80612@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/53f591b806124cb6f10f3a6978e45a3ca296f5ae
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 11 ++++++++---
 pkgs/by-name/ma/mautrix-whatsapp/update.sh   | 16 ++++++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-whatsapp/update.sh

diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index f8e06b3b4c51..384e0b25fb46 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  nix-update-script,
   buildGoModule,
   fetchFromGitHub,
   testers,
@@ -10,7 +9,13 @@
 buildGoModule (finalAttrs: {
   pname = "mautrix-whatsapp";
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
@@ -29,7 +34,7 @@ buildGoModule (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
     tests.version = testers.testVersion {
       package = mautrix-whatsapp;
       version = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ma/mautrix-whatsapp/update.sh b/pkgs/by-name/ma/mautrix-whatsapp/update.sh
new file mode 100755
index 000000000000..dc09b5003c67
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-whatsapp/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/whatsapp/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-whatsapp
