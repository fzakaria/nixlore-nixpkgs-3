From: "Thorsten Weber" <cpt.chaos83@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix mysql test after #63862 introduced non-functional initialScript
Date: Tue, 02 Jul 2019 22:47:07 +0000
Message-ID: <64199.patch.b7907dc1ae30@nixpkgs.nixlore.dev>
In-Reply-To: <64199@nixpkgs.nixlore.dev>
References: <64199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64199/commits/b7907dc1ae3097293e1bb05d2a0c679b0959dea3
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mysql.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
index f712357b9ff0..abf9606aa366 100644
--- a/nixos/tests/mysql.nix
+++ b/nixos/tests/mysql.nix
@@ -29,10 +29,10 @@ import ./make-test.nix ({ pkgs, ...} : {
         users.users.testuser = { };
         services.mysql.enable = true;
         services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
-          echo "ALTER USER root@localhost IDENTIFIED WITH unix_socket;"
-          echo "DELETE FROM mysql.user WHERE password = ''' AND plugin = ''';"
-          echo "DELETE FROM mysql.user WHERE user = ''';"
-          echo "FLUSH PRIVILEGES;"
+          ALTER USER root@localhost IDENTIFIED WITH unix_socket;
+          DELETE FROM mysql.user WHERE password = ''' AND plugin = ''';
+          DELETE FROM mysql.user WHERE user = ''';
+          FLUSH PRIVILEGES;
         '';
         services.mysql.ensureDatabases = [ "testdb" ];
         services.mysql.ensureUsers = [{
