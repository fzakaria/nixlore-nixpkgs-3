From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mariadb: add link to all mysql tests
Date: Thu, 02 Apr 2020 21:06:16 +0000
Message-ID: <84136.patch.585bbc598c17@nixpkgs.nixlore.dev>
In-Reply-To: <84136@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136/commits/585bbc598c1787090fd8e144339dff77d10d02cf
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index ad9397a8bc39..9b5118eacc36 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -104,6 +104,10 @@ common = rec { # attributes common to both builds
   passthru.tests = {
     mariadb-galera-mariabackup = nixosTests.mariadb-galera-mariabackup;
     mariadb-galera-rsync = nixosTests.mariadb-galera-rsync;
+    mysql = nixosTests.mysql;
+    mysql-autobackup = nixosTests.mysql-autobackup;
+    mysql-backup = nixosTests.mysql-backup;
+    mysql-replication = nixosTests.mysql-replication;
   };
 
   meta = {
