From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] change transparent_hugepage handling as advised by mongodb startup
Date: Mon, 09 May 2016 09:37:26 +0000
Message-ID: <15317.patch.fe014fe8d28c@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/fe014fe8d28c688cdc7b88aca896b5169dca27fd
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mongodb.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/flyingcircus/roles/mongodb.nix b/nixos/modules/flyingcircus/roles/mongodb.nix
index 3fbfd3f9f1a9..cfa0421631e6 100644
--- a/nixos/modules/flyingcircus/roles/mongodb.nix
+++ b/nixos/modules/flyingcircus/roles/mongodb.nix
@@ -40,6 +40,13 @@ in
     ${local_config}
     '';
 
+  systemd.services.mongodb.preStart = ''
+      echo never > /sys/kernel/mm/transparent_hugepage/defrag
+  '';
+  systemd.services.mongodb.postStop = ''
+      echo always > /sys/kernel/mm/transparent_hugepage/defrag
+  '';
+
     users.users.mongodb = {
       shell = "/run/current-system/sw/bin/bash";
       home = "/srv/mongodb";
