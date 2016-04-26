From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] Let MySQL listen everywhere, the firewall is secure enough by default.
Date: Tue, 26 Apr 2016 09:01:07 +0000
Message-ID: <14995.patch.0d13634df35f@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/0d13634df35f99adc89dda76c9954fede2906f8e
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mysql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/roles/mysql.nix b/nixos/modules/flyingcircus/roles/mysql.nix
index ea4928e0dc8f..93f5728c5fcb 100644
--- a/nixos/modules/flyingcircus/roles/mysql.nix
+++ b/nixos/modules/flyingcircus/roles/mysql.nix
@@ -82,7 +82,7 @@ in
             wait_timeout               = 28800
             connect_timeout            = 10
 
-            bind-address               = 127.0.0.1
+            bind-address               = 0.0.0.0
             max_connections            = 1000
             thread_cache_size          = 128
             myisam-recover-options     = FORCE
