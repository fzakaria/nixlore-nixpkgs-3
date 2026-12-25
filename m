From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-*: fix updateScript
Date: Fri, 25 Dec 2026 01:02:55 +0000
Message-ID: <607095.patch.a83452027150@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095/commits/a834520271507c8c4baf040f55e6659e27715f49
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gmessages/package.nix |  3 +--
 pkgs/by-name/ma/mautrix-gmessages/update.sh   | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-gvoice/package.nix    |  3 +--
 pkgs/by-name/ma/mautrix-gvoice/update.sh      | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-linkedin/package.nix  |  3 +--
 pkgs/by-name/ma/mautrix-linkedin/update.sh    | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-meta/package.nix      |  3 +--
 pkgs/by-name/ma/mautrix-meta/update.sh        | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-slack/package.nix     |  3 +--
 pkgs/by-name/ma/mautrix-slack/update.sh       | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-twitter/package.nix   |  3 +--
 pkgs/by-name/ma/mautrix-twitter/update.sh     | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-whatsapp/package.nix  |  3 +--
 pkgs/by-name/ma/mautrix-whatsapp/update.sh    | 16 ++++++++++++++++
 pkgs/by-name/ma/mautrix-zulip/package.nix     |  3 +--
 pkgs/by-name/me/meowlnir/package.nix          |  3 +--
 pkgs/by-name/me/meowlnir/update.sh            | 16 ++++++++++++++++
 17 files changed, 137 insertions(+), 18 deletions(-)
 create mode 100755 pkgs/by-name/ma/mautrix-gmessages/update.sh
 create mode 100755 pkgs/by-name/ma/mautrix-gvoice/update.sh
 create mode 100755 pkgs/by-name/ma/mautrix-linkedin/update.sh
 create mode 100755 pkgs/by-name/ma/mautrix-meta/update.sh
 create mode 100755 pkgs/by-name/ma/mautrix-slack/update.sh
 create mode 100755 pkgs/by-name/ma/mautrix-twitter/update.sh
 create mode 100755 pkgs/by-name/ma/mautrix-whatsapp/update.sh
 create mode 100755 pkgs/by-name/me/meowlnir/update.sh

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
diff --git a/pkgs/by-name/ma/mautrix-gvoice/package.nix b/pkgs/by-name/ma/mautrix-gvoice/package.nix
index 241bf3917805..4a406acf499b 100644
--- a/pkgs/by-name/ma/mautrix-gvoice/package.nix
+++ b/pkgs/by-name/ma/mautrix-gvoice/package.nix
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
diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
index 18e27a03c695..694361aeb2d1 100644
--- a/pkgs/by-name/ma/mautrix-linkedin/package.nix
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   versionCheckHook,
 }:
 
@@ -35,7 +34,7 @@ buildGoModule (finalAttrs: {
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
diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 9c570e1d47c3..90c8043f575d 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -1,7 +1,6 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
   lib,
   nixosTests,
   testers,
@@ -47,7 +46,7 @@ buildGoModule (finalAttrs: {
       };
     };
 
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/ma/mautrix-meta/update.sh b/pkgs/by-name/ma/mautrix-meta/update.sh
new file mode 100755
index 000000000000..7e63f8df24bc
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-meta/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+RELEASE=$(curl -sSL https://api.github.com/repos/mautrix/meta/releases/latest | jq -r .name)
+
+if [ -z "$RELEASE" ]; then
+    echo "Failed to fetch latest release"
+    exit 1
+fi
+
+# Strip leading v from version
+VERSION="${RELEASE#v}"
+
+nix-update --commit --version "${VERSION}" mautrix-meta
diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 05655aed0ecc..e30c84a9cae0 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   olm,
-  nix-update-script,
   versionCheckHook,
   testers,
   mautrix-slack,
@@ -48,7 +47,7 @@ buildGoModule (finalAttrs: {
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
diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index f8e06b3b4c51..e185a6e80b04 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  nix-update-script,
   buildGoModule,
   fetchFromGitHub,
   testers,
@@ -29,7 +28,7 @@ buildGoModule (finalAttrs: {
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
diff --git a/pkgs/by-name/ma/mautrix-zulip/package.nix b/pkgs/by-name/ma/mautrix-zulip/package.nix
index 390d9a34fda5..37760a6a02c6 100644
--- a/pkgs/by-name/ma/mautrix-zulip/package.nix
+++ b/pkgs/by-name/ma/mautrix-zulip/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -32,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   doCheck = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  # no updateScript until back on stable releases
 
   meta = {
     homepage = "https://github.com/mautrix/zulip";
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
