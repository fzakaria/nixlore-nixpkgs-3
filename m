From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] bulwark-plugins: update
Date: Fri, 16 Oct 2026 17:47:17 +0000
Message-ID: <574920.patch.f845c9dc95bf@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/f845c9dc95bf50693df1e1c33ff532a024bd4131
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174717.rolTNK17Oy1a9Eb0qRPbpVqcLUifjD2A-GrPYogf4c0@z>

---
 pkgs/by-name/bu/bulwark/plugins.nix | 132 ++++++++++++++++------------
 1 file changed, 75 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index 92b7261d26cc..6a4cfc20c106 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -125,13 +125,15 @@ in
   });
   calendar-agenda = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-calendar-agenda";
-    version = "1.2.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/calendar-agenda/${finalAttrs.version}";
-      hash = "sha256-p6RIndNGifU70JadAbWmTT5RE2kOgEVmXKCaa6CkFp0=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "calendar-agenda@${finalAttrs.version}";
+      hash = "sha256-diccBMMH3KB/jvQA4R1ZWFW7gdPs/wu9lOMDwWG62+g=";
     };
+    sourceRoot = "${finalAttrs.src.name}/calendar-agenda";
+    npmDepsHash = "sha256-ufBbbHup+Eg5HZ8nSDoUsNa+nWGzXQRvJXJJejUzBfg=";
     meta = {
       description = "Shows an agenda of your upcoming calendar events in the sidebar";
       homepage = "https://extensions.bulwarkmail.org/extension/calendar-agenda";
@@ -212,13 +214,15 @@ in
   });
   external-link-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-link-warning";
-    version = "1.2.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-link-warning/${finalAttrs.version}";
-      hash = "sha256-FHq3l5yhVpwcgzbXMI7L5l6+wVwRODm56SJSFQuaRAY=";
-      extension = "zip";
-      stripRoot = false;
+    version = "2.1.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "external-link-warning@${finalAttrs.version}";
+      hash = "sha256-jEllVBefriBlaJw0a4KnvIIg6tAQ+AW0jhSlxKJ4jFY=";
     };
+    sourceRoot = "${finalAttrs.src.name}/external-link-warning";
+    npmDepsHash = "sha256-a1YFNy5imD5oQ0HrAMu14Qbiw/XRsegGqsaN/oqm4MA=";
     meta = {
       description = "Warns before opening external links to unknown domains";
       homepage = "https://extensions.bulwarkmail.org/extension/external-link-warning";
@@ -228,13 +232,15 @@ in
   });
   external-mail-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-mail-warning";
-    version = "1.3.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-mail-warning/${finalAttrs.version}";
-      hash = "sha256-J0+WCqc8GGw8txZ1g/4JhnivcLA5iuZOQdlXuUSJMxA=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.7.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "external-mail-warning@${finalAttrs.version}";
+      hash = "sha256-jEllVBefriBlaJw0a4KnvIIg6tAQ+AW0jhSlxKJ4jFY=";
     };
+    sourceRoot = "${finalAttrs.src.name}/external-mail-warning";
+    npmDepsHash = "sha256-N0GWUFfkj6yU/1761M9L04ktRpoBkxg3T1W4IJ1j7Pc=";
     meta = {
       description = "Warns before sending email to recipients outside your safe-domain list";
       homepage = "https://extensions.bulwarkmail.org/extension/external-mail-warning";
@@ -278,13 +284,15 @@ in
   });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
-    version = "1.3.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/gravatar/${finalAttrs.version}";
-      hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "gravatar@${finalAttrs.version}";
+      hash = "sha256-/kAIIcxV0D+Arc4n1B/wkzDjWBRtNt+zzfkvPYMKQ2A=";
     };
+    sourceRoot = "${finalAttrs.src.name}/gravatar";
+    npmDepsHash = "sha256-dce4DHH5Dvr0qQFMMInwZ6QoJF9AjjaqheO8lqapKAc=";
     meta = {
       description = "Resolves Gravatar profile pictures for email contacts via the avatar transform hook";
       homepage = "https://extensions.bulwarkmail.org/extension/gravatar";
@@ -312,13 +320,15 @@ in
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
@@ -328,13 +338,15 @@ in
   });
   jitsi-meet = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-jitsi-meet";
-    version = "1.0.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/jitsi-meet/${finalAttrs.version}";
-      hash = "sha256-8HYA5Ihi3D9ia4RxxM/J3lfB1qxB3LDyVYx4TDTNSJo=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "jitsi-meet@${finalAttrs.version}";
+      hash = "sha256-WM6Lcm7g5MNgYZjUj8mX3afp/vwbqdrYhWLXo3lj6q8=";
     };
+    sourceRoot = "${finalAttrs.src.name}/jitsi-meet";
+    npmDepsHash = "sha256-+eppD5u0XDbMigkd615OnCqJFymGJA/8HzdD/x7h1ek=";
     meta = {
       description = "Adds a 'Add Jitsi Meeting' button to calendar events";
       homepage = "https://extensions.bulwarkmail.org/extension/jitsi-meet";
@@ -502,14 +514,14 @@ in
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
@@ -519,13 +531,15 @@ in
   });
   quick-notes = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-quick-notes";
-    version = "1.0.0";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/quick-notes/${finalAttrs.version}";
-      hash = "sha256-Hh9tTuL0OGSxZWUj2seYD6038ny1DubInpSdtAntOgU=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.4.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "quick-notes@${finalAttrs.version}";
+      hash = "sha256-WM6Lcm7g5MNgYZjUj8mX3afp/vwbqdrYhWLXo3lj6q8=";
     };
+    sourceRoot = "${finalAttrs.src.name}/quick-notes";
+    npmDepsHash = "sha256-blzd/soL4EmbjNsi1NApVsq6+Q4JSKb05twlGO9MIIs=";
     meta = {
       description = "Per-email sticky notes in the sidebar — jot notes while reading emails";
       homepage = "https://extensions.bulwarkmail.org/extension/quick-notes";
@@ -571,13 +585,15 @@ in
   });
   smime = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-smime";
-    version = "1.0.2";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/smime/${finalAttrs.version}";
-      hash = "sha256-BGOOkZu3EHCo4uM+g4B81B+6BoXGLlq++hfbevfpWVc=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.8.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "smime@${finalAttrs.version}";
+      hash = "sha256-WqkfVB9s0jtjeQSb14LrPto8lZ+ADpAYdT1ZPN0LiWo=";
     };
+    sourceRoot = "${finalAttrs.src.name}/smime";
+    npmDepsHash = "sha256-R76EO6wzxIUujcirSHA9Br8ekv5LhwxWOGEGhuG/jxo=";
     meta = {
       description = "End-to-end S/MIME for webmail";
       homepage = "https://extensions.bulwarkmail.org/extension/smime";
@@ -605,13 +621,15 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.2.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "spam-score@${finalAttrs.version}";
+      hash = "sha256-DNX78VfMWrEVrggc78jBuhXHarMHhm1TEJ11ph+1dh4=";
     };
+    sourceRoot = "${finalAttrs.src.name}/spam-score";
+    npmDepsHash = "sha256-LsB8K0vVCggI81jEV8Ej6Se+xlbzZgAYo4Ergf4hmOo=";
     meta = {
       description = "Adds a Spam Analysis section to a message's \"More details\" panel";
       homepage = "https://extensions.bulwarkmail.org/extension/spam-score";
