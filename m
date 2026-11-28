From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] playwright-driver: fix darwin build
Date: Sat, 28 Nov 2026 12:04:24 +0000
Message-ID: <594554.patch.987aec033187@nixpkgs.nixlore.dev>
In-Reply-To: <594554@nixpkgs.nixlore.dev>
References: <594554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594554/commits/987aec033187689d6cf4d15c7709c290340f8978
X-GitHub-Login: benknight135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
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
