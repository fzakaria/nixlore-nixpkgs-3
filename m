From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tt-rss service: Use the correct user to run the application
Date: Sat, 27 Aug 2016 21:06:08 +0000
Message-ID: <18047.patch.3a4db71b35de@nixpkgs.nixlore.dev>
In-Reply-To: <18047@nixpkgs.nixlore.dev>
References: <18047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18047/commits/3a4db71b35dee7a4c427ae9692f8a0a8e2c1924d
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tt-rss.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 83d2b8ad5af6..db8099032331 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -105,7 +105,7 @@ let
         default = "nginx";
         example = "nginx";
         description = ''
-          User account under which both the service and the web-application run.
+          User account under which both the update daemon and the web-application run.
         '';
       };
 
@@ -462,7 +462,7 @@ let
         listen.owner = nginx
         listen.group = nginx
         listen.mode = 0600
-        user = nginx
+        user = ${cfg.user}
         pm = dynamic
         pm.max_children = 75
         pm.start_servers = 10
