From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] playwright-driver: fix darwin build
Date: Sat, 19 Dec 2026 13:28:14 +0000
Message-ID: <604656.patch.6bf87487cc0b@nixpkgs.nixlore.dev>
In-Reply-To: <604656@nixpkgs.nixlore.dev>
References: <604656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604656/commits/6bf87487cc0b452d2c58d606e3760bafab9df272
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
(cherry picked from commit 987aec033187689d6cf4d15c7709c290340f8978)
---
 pkgs/development/web/playwright/driver.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index ed3b68d65772..950042286816 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -40,7 +40,13 @@ let
       jq
     ];
 
-    env.ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+    env = {
+      ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+      # utils/build/build.js uses chokidar (even for non-watch builds) to glob the files to copy.
+      # On darwin, its native fs.watch watchers exhaust file descriptors (EMFILE).
+      # Polling only uses stat, which avoids the issue.
+      CHOKIDAR_USEPOLLING = true;
+    };
 
     postPatch = ''
       sed -i '/\/\/ Update test runner./,/^\s*$/{d}' utils/build/build.js
