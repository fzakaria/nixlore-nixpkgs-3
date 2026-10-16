From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bulwark-plugins: update
Date: Fri, 16 Oct 2026 17:47:16 +0000
Message-ID: <574920.patch.3419befcd301@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/3419befcd3015eb094f49e1dd9c7af5cbc8575ee
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174716.beqc-2zRtcY1BWO4cG1Ib2wconYETG9RviLyi2JbrbM@z>

---
 pkgs/by-name/bu/bulwark/plugins.nix | 132 ++++++++++++++++------------
 1 file changed, 75 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index cc7631633975..dad6802f9130 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -119,13 +119,15 @@ in
   });
   calendar-agenda = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-calendar-agenda";
-    version = "1.2.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/calendar-agenda/${finalAttrs.version}";
-      hash = "sha256-p6RIndNGifU70JadAbWmTT5RE2kOgEVmXKCaa6CkFp0=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "calendar-agenda@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/calendar-agenda";
+    npmDepsHash = "sha256-Ew95K27GgPH7nO2x0sLAx93UiGhpAxRl4eGy9ZSACBs=";
     meta = {
       description = "Shows an agenda of your upcoming calendar events in the sidebar";
       homepage = "https://extensions.bulwarkmail.org/extension/calendar-agenda";
@@ -206,13 +208,15 @@ in
   });
   external-link-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-link-warning";
-    version = "1.2.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-link-warning/${finalAttrs.version}";
-      hash = "sha256-FHq3l5yhVpwcgzbXMI7L5l6+wVwRODm56SJSFQuaRAY=";
-      extension = "zip";
-      stripRoot = false;
+    version = "2.1.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "external-link-warning@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/external-link-warning";
+    npmDepsHash = "sha256-WpthfLuZriSkN8Mdx+p10VZuXQvdDDLL2tZ6txaGaeo=";
     meta = {
       description = "Warns before opening external links to unknown domains";
       homepage = "https://extensions.bulwarkmail.org/extension/external-link-warning";
@@ -222,13 +226,15 @@ in
   });
   external-mail-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-mail-warning";
-    version = "1.3.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-mail-warning/${finalAttrs.version}";
-      hash = "sha256-J0+WCqc8GGw8txZ1g/4JhnivcLA5iuZOQdlXuUSJMxA=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.7.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "external-mail-warning@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/external-mail-warning";
+    npmDepsHash = "sha256-3y7q9R8Dhx12oyzCiO9eecJILpambPOpPjWVFUvDZ7w=";
     meta = {
       description = "Warns before sending email to recipients outside your safe-domain list";
       homepage = "https://extensions.bulwarkmail.org/extension/external-mail-warning";
@@ -272,13 +278,15 @@ in
   });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
-    version = "1.3.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/gravatar/${finalAttrs.version}";
-      hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "gravatar@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/gravatar";
+    npmDepsHash = "sha256-28vlaZnyH1Y5BMpuGpFbfn+FZrK/sVAOOEj8cExiIhM=";
     meta = {
       description = "Resolves Gravatar profile pictures for email contacts via the avatar transform hook";
       homepage = "https://extensions.bulwarkmail.org/extension/gravatar";
@@ -306,13 +314,15 @@ in
   });
   impersonation-notice = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-impersonation-notice";
-    version = "1.2.5";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/impersonation-notice/${finalAttrs.version}";
-      hash = "sha256-BuE+51gOAMFAsfrRK8O+1SNJ2G/L1NQ9WBYZZq7tlko=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.6.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "impersonation-notice@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/impersonation-notice";
+    npmDepsHash = "sha256-mcfIiSM8+k12ZOVfL5mrxnLURWsbVDf+bEQa3ceVg4g=";
     meta = {
       description = "Shows a persistent top-of-app banner when the active session is a Stalwart master-user impersonation";
       homepage = "https://extensions.bulwarkmail.org/extension/impersonation-notice";
@@ -322,13 +332,15 @@ in
   });
   jitsi-meet = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-jitsi-meet";
-    version = "1.0.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/jitsi-meet/${finalAttrs.version}";
-      hash = "sha256-8HYA5Ihi3D9ia4RxxM/J3lfB1qxB3LDyVYx4TDTNSJo=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "jitsi-meet@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/jitsi-meet";
+    npmDepsHash = "sha256-Zsi2kBqE9O/2Yrfu1rB62ffOtAbTk2+RRigbL7HLSGU=";
     meta = {
       description = "Adds a 'Add Jitsi Meeting' button to calendar events";
       homepage = "https://extensions.bulwarkmail.org/extension/jitsi-meet";
@@ -496,14 +508,14 @@ in
   });
   pgp-true-end-to-end = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-pgp-true-end-to-end";
-    version = "2.0.0";
+    version = "2.1.0";
     src = fetchFromGitHub {
       owner = "paulhenry46";
       repo = "pgp-plugin";
       tag = finalAttrs.version;
-      hash = "sha256-VFX6kiOf0UclAT1Tntg3vmfBUK5Kevh0Vq57XEizcWA=";
+      hash = "sha256-M4FngMZMuY5jAGtpTFsoZCE4SlsyFk+tiyZlJx0Mmq0=";
     };
-    npmDepsHash = "sha256-O84i5VyIJ+MlhQAJhXRjmlzmwPl910HTFwFWg/vzrUE=";
+    npmDepsHash = "sha256-+C7Rgl5VdHW42BGXC+Bfab2AFJ9QC/4W3ZHqureYLbE=";
     meta = {
       description = "End-to-end OpenPGP for webmail";
       homepage = "https://github.com/paulhenry46/pgp-plugin";
@@ -529,13 +541,15 @@ in
   });
   quick-notes = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-quick-notes";
-    version = "1.0.0";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/quick-notes/${finalAttrs.version}";
-      hash = "sha256-Hh9tTuL0OGSxZWUj2seYD6038ny1DubInpSdtAntOgU=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.4.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "quick-notes@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/quick-notes";
+    npmDepsHash = "sha256-cTR48Th/wBVpEroZO/0qm53P488yZDO31cQOnGWlQWI=";
     meta = {
       description = "Per-email sticky notes in the sidebar — jot notes while reading emails";
       homepage = "https://extensions.bulwarkmail.org/extension/quick-notes";
@@ -581,13 +595,15 @@ in
   });
   smime = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-smime";
-    version = "1.0.2";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/smime/${finalAttrs.version}";
-      hash = "sha256-BGOOkZu3EHCo4uM+g4B81B+6BoXGLlq++hfbevfpWVc=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.7.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "smime@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/smime";
+    npmDepsHash = "sha256-8dMmJGCmf1tDKylz0oSfcEbHQ4rdSxK5MK1OMX4noDg=";
     meta = {
       description = "End-to-end S/MIME for webmail";
       homepage = "https://extensions.bulwarkmail.org/extension/smime";
@@ -615,13 +631,15 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.2.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "spam-score@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/spam-score";
+    npmDepsHash = "sha256-8KlwX9Js6OgyD4Se+pEHWSKaEkf9ZPpbF0oNqbwwSSE=";
     meta = {
       description = "Adds a Spam Analysis section to a message's \"More details\" panel";
       homepage = "https://extensions.bulwarkmail.org/extension/spam-score";
