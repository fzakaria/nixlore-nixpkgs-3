From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] bulwark-plugins: update
Date: Fri, 16 Oct 2026 17:47:22 +0000
Message-ID: <574920.patch.3f165484be79@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/3f165484be79096640d264752e07598d8fcb4206
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 138 ++++++++++++++++------------
 1 file changed, 78 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index 41377e859d40..3aef5c469ccb 100644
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
+    version = "1.4.5";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "calendar-agenda@${finalAttrs.version}";
+      hash = "sha256-t458d7LNj2AgSygloEvhefr/P309FSS0N1QlHqJjjtI=";
     };
+    sourceRoot = "${finalAttrs.src.name}/calendar-agenda";
+    npmDepsHash = "sha256-qxNRR4hkE0SXUpE6i2C+tFME5Hal6kzgu6yJsqyf0vU=";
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
+    version = "2.0.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "external-link-warning@${finalAttrs.version}";
+      hash = "sha256-9VAKo18R0lY7FB7iIUB1nmP+j6CDdKRAXkahhqbm0T4=";
     };
+    sourceRoot = "${finalAttrs.src.name}/external-link-warning";
+    npmDepsHash = "sha256-64OAipXBoSAo1kATUAsgGLSvk5go7DgIHXpqDTMKk4A=";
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
+    version = "1.6.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "external-mail-warning@${finalAttrs.version}";
+      hash = "sha256-8RkihUct6gH6/v35qX8KwZPqLHVQo7FHQdCmNJG4Ixk=";
     };
+    sourceRoot = "${finalAttrs.src.name}/external-mail-warning";
+    npmDepsHash = "sha256-V7i8WiGKWIAdY50pkt2nYEbGyW01IfvLRr4So58h1ZU=";
     meta = {
       description = "Warns before sending email to recipients outside your safe-domain list";
       homepage = "https://extensions.bulwarkmail.org/extension/external-mail-warning";
@@ -254,13 +260,15 @@ in
   });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
-    version = "1.3.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/gravatar/${finalAttrs.version}";
-      hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.4.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "gravatar@${finalAttrs.version}";
+      hash = "sha256-pjSOPp3qQXuDCb8Gd5MBGU6eRpB2C3WHJdKnNlNoEdw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/gravatar";
+    npmDepsHash = "sha256-mBtjkDEjuCvmguevzBTFwZfCrevfaKsTYTaKIl9TDL8=";
     meta = {
       description = "Resolves Gravatar profile pictures for email contacts via the avatar transform hook";
       homepage = "https://extensions.bulwarkmail.org/extension/gravatar";
@@ -288,13 +296,15 @@ in
   });
   impersonation-notice = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-impersonation-notice";
-    version = "1.2.5";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/impersonation-notice/${finalAttrs.version}";
-      hash = "sha256-BuE+51gOAMFAsfrRK8O+1SNJ2G/L1NQ9WBYZZq7tlko=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.5.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "impersonation-notice@${finalAttrs.version}";
+      hash = "sha256-NG1myAwYBFIwWBgTEQBEfB8HU4cRFHOu/rEUQsG6HY0=";
     };
+    sourceRoot = "${finalAttrs.src.name}/impersonation-notice";
+    npmDepsHash = "sha256-J90aTaWIALKxdgYXyTtDe8lmSYO/wINy3JgRisPXx0E=";
     meta = {
       description = "Shows a persistent top-of-app banner when the active session is a Stalwart master-user impersonation";
       homepage = "https://extensions.bulwarkmail.org/extension/impersonation-notice";
@@ -304,13 +314,15 @@ in
   });
   jitsi-meet = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-jitsi-meet";
-    version = "1.0.1";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/jitsi-meet/${finalAttrs.version}";
-      hash = "sha256-8HYA5Ihi3D9ia4RxxM/J3lfB1qxB3LDyVYx4TDTNSJo=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.4.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "jitsi-meet@${finalAttrs.version}";
+      hash = "sha256-7/RoyKb1qTsEhRX7VwmMsbxDwoaU7XS/Dv8+Iwy+Edw=";
     };
+    sourceRoot = "${finalAttrs.src.name}/jitsi-meet";
+    npmDepsHash = "sha256-eUr0xhX11jSL5hKL6Iz6DX7P7A+gBje+RyrJaUz5P8U=";
     meta = {
       description = "Adds a 'Add Jitsi Meeting' button to calendar events";
       homepage = "https://extensions.bulwarkmail.org/extension/jitsi-meet";
@@ -424,15 +436,15 @@ in
   });
   paperless = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-paperless";
-    version = "1.2.2";
+    version = "1.3.0";
     src = fetchFromGitHub {
       owner = "bulwarkmail";
       repo = "plugins";
       tag = "paperless@${finalAttrs.version}";
-      hash = "sha256-2LDXyG/x2PBJOjq5Qljwhmc+JzI5IOhdplsB0/+2Hxc=";
+      hash = "sha256-i1D2SPA81KV/4rIR23EzxmAHwf5dSqmTZV1+DupfXvg=";
     };
     sourceRoot = "${finalAttrs.src.name}/paperless";
-    npmDepsHash = "sha256-DOCB2k+jRrRVxcFDd1ZD/b0Yt11CthFw7Lt7GGqwlqM=";
+    npmDepsHash = "sha256-iNiOxI5IB1YR4TzBokRdgfnYLp0pVF1ekfDkeKsor7s=";
     meta = {
       description = "Send attachments and messages to Paperless-ngx, find your documents there and attach them to new mail";
       homepage = "https://extensions.bulwarkmail.org/extension/paperless";
@@ -478,14 +490,14 @@ in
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
@@ -511,13 +523,15 @@ in
   });
   quick-notes = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-quick-notes";
-    version = "1.0.0";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/quick-notes/${finalAttrs.version}";
-      hash = "sha256-Hh9tTuL0OGSxZWUj2seYD6038ny1DubInpSdtAntOgU=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.3.3";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "quick-notes@${finalAttrs.version}";
+      hash = "sha256-er97XE2yNmsFLzwaocA8pUMbsXWQBg/X0hxgZh6+dO8=";
     };
+    sourceRoot = "${finalAttrs.src.name}/quick-notes";
+    npmDepsHash = "sha256-d5CIHxFWZdhYNspXMUnjcPFapRIXiLYZmWxxGH4utys=";
     meta = {
       description = "Per-email sticky notes in the sidebar — jot notes while reading emails";
       homepage = "https://extensions.bulwarkmail.org/extension/quick-notes";
@@ -563,13 +577,15 @@ in
   });
   smime = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-smime";
-    version = "1.0.2";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/smime/${finalAttrs.version}";
-      hash = "sha256-BGOOkZu3EHCo4uM+g4B81B+6BoXGLlq++hfbevfpWVc=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.6.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "smime@${finalAttrs.version}";
+      hash = "sha256-H8YeFdpM6wGdei2zt85C5LJVhfViBUUqnux6RUbH/5A=";
     };
+    sourceRoot = "${finalAttrs.src.name}/smime";
+    npmDepsHash = "sha256-SN4X/GymXI5lOdHab90ZJN3A77qCibP+5BQgK4TeYbQ=";
     meta = {
       description = "End-to-end S/MIME for webmail";
       homepage = "https://extensions.bulwarkmail.org/extension/smime";
@@ -579,13 +595,15 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
-    src = fetchzip {
-      url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
-      extension = "zip";
-      stripRoot = false;
+    version = "1.1.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "spam-score@${finalAttrs.version}";
+      hash = "sha256-Kj6v2p9lWTlWxFQi+54EOhCEyg/dbIlAU4mNwvfufYs=";
     };
+    sourceRoot = "${finalAttrs.src.name}/spam-score";
+    npmDepsHash = "sha256-h42I+It0CUDo1btAIOjPpPS0BPQAXxf5m/g7hRv2Mik=";
     meta = {
       description = "Adds a Spam Analysis section to a message's \"More details\" panel";
       homepage = "https://extensions.bulwarkmail.org/extension/spam-score";
