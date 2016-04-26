From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] Basic monitoring for PostgreSQL
Date: Tue, 26 Apr 2016 09:00:46 +0000
Message-ID: <14995.patch.2f0243593a2d@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/2f0243593a2d9f0685d4e65d98bbcb11264adbe3
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20490
---
 nixos/modules/flyingcircus/roles/postgresql.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/flyingcircus/roles/postgresql.nix b/nixos/modules/flyingcircus/roles/postgresql.nix
index 0ff0fef71424..925b55f5e21f 100644
--- a/nixos/modules/flyingcircus/roles/postgresql.nix
+++ b/nixos/modules/flyingcircus/roles/postgresql.nix
@@ -126,6 +126,7 @@ in
       # Service users may switch to the postgres system user
       %sudo-srv ALL=(postgres) ALL
       %service ALL=(postgres) ALL
+      %sensuclient ALL=(postgres) ALL
     '';
 
     # System tweaks
@@ -197,9 +198,18 @@ in
         '';
 
     services.postgresql.authentication = ''
+      local postgres root       trust
       host all  all  0.0.0.0/0  md5
       host all  all  ::/0       md5
     '';
+
+    flyingcircus.services.sensu-client.checks = {
+      postgresql = {
+        notification = "PostgreSQL alive";
+        command =  "/var/setuid-wrappers/sudo -u postgres check-postgres-alive.rb -d postgres";
+      };
+    };
+
   };
 
 }
