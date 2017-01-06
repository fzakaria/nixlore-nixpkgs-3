From: "Dan Peebles" <pumpkingod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpd module: don't create documentRoot directory if it doesn't exist
Date: Fri, 06 Jan 2017 02:21:58 +0000
Message-ID: <21703.patch.df7b4f4f6f12@nixpkgs.nixlore.dev>
In-Reply-To: <21703@nixpkgs.nixlore.dev>
References: <21703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21703/commits/df7b4f4f6f12ff090f48108838353531aff92507
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hides bugs and do you ever actually want to serve up an empty directory?
It was pretty confusing to me when it tried to write into a read-only store
path because I accidentally pointed it to the wrong store path.
---
 .../modules/services/web-servers/apache-httpd/default.nix  | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 84c608ca2ab1..dc0ca501a484 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -709,13 +709,6 @@ in
             ''}
             mkdir -m 0700 -p ${mainCfg.logDir}
 
-            ${optionalString (mainCfg.documentRoot != null)
-            ''
-              # Create the document root directory if does not exists yet
-              mkdir -p ${mainCfg.documentRoot}
-            ''
-            }
-
             # Get rid of old semaphores.  These tend to accumulate across
             # server restarts, eventually preventing it from restarting
             # successfully.
