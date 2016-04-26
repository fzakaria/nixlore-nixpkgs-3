From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] Increase readahead for PostgreSQL and MySQL
Date: Tue, 26 Apr 2016 09:01:12 +0000
Message-ID: <14995.patch.989f7d2de35f@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/989f7d2de35f57ca0f125b7107aedad61454aa3b
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20037
---
 nixos/modules/flyingcircus/roles/mysql.nix      | 5 ++++-
 nixos/modules/flyingcircus/roles/postgresql.nix | 7 ++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/roles/mysql.nix b/nixos/modules/flyingcircus/roles/mysql.nix
index 93f5728c5fcb..e6af7d9f21cd 100644
--- a/nixos/modules/flyingcircus/roles/mysql.nix
+++ b/nixos/modules/flyingcircus/roles/mysql.nix
@@ -192,6 +192,9 @@ in
             %sudo-srv       ALL=(root) MYSQL_RESTART
         '';
 
+        services.udev.extraRules = ''
+          # increase readahead for mysql
+          SUBSYSTEM=="block", ATTR{queue/rotational}=="1", ACTION=="add|change", KERNEL=="vd[a-z]", ATTR{bdi/read_ahead_kb}="1024", ATTR{queue/read_ahead_kb}="1024"
+        '';
     };
-
 }
diff --git a/nixos/modules/flyingcircus/roles/postgresql.nix b/nixos/modules/flyingcircus/roles/postgresql.nix
index 925b55f5e21f..0dc075f8b753 100644
--- a/nixos/modules/flyingcircus/roles/postgresql.nix
+++ b/nixos/modules/flyingcircus/roles/postgresql.nix
@@ -135,7 +135,12 @@ in
       "kernel.shmall" = toString (shared_memory_max / 4096);
     };
 
-        # Custom postgresql configuration
+    services.udev.extraRules = ''
+      # increase readahead for postgresql
+      SUBSYSTEM=="block", ATTR{queue/rotational}=="1", ACTION=="add|change", KERNEL=="vd[a-z]", ATTR{bdi/read_ahead_kb}="1024", ATTR{queue/read_ahead_kb}="1024"
+    '';
+
+    # Custom postgresql configuration
     services.postgresql.extraConfig = ''
       #------------------------------------------------------------------------------
       # CONNECTIONS AND AUTHENTICATION
