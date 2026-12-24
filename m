From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixosTests.mariadb-galera: test galera_new_cluster
Date: Thu, 24 Dec 2026 09:40:54 +0000
Message-ID: <606832.patch.3eefe6aedefb@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/3eefe6aedefb3043cd4cf96d61c29ef5c9e863e9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094054.s-qQFPSN810CwPmpXatcSinNwCGYQxqngvRl8xknqNE@z>

I just noticed galera_new_cluster fails on my cluster, and we just pass the nixostest because the cluster address is empty for one node :/ in a testcase

(cherry picked from commit f5449a9423103b38fb712e5a1e9bcd80528a1866)
---
 nixos/tests/mysql/mariadb-galera.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/mysql/mariadb-galera.nix b/nixos/tests/mysql/mariadb-galera.nix
index b659f4647472..3f58ae8b4c44 100644
--- a/nixos/tests/mysql/mariadb-galera.nix
+++ b/nixos/tests/mysql/mariadb-galera.nix
@@ -91,8 +91,8 @@ let
 
                   clusterAddress =
                     "gcomm://"
-                    + lib.optionalString (id == 2 || id == 3) "galera_01,galera_02,galera_03"
-                    + lib.optionalString (id == 5 || id == 6) "galera_04,galera_05,galera_06";
+                    + lib.optionalString (id == 1 || id == 2 || id == 3) "galera_01,galera_02,galera_03"
+                    + lib.optionalString (id == 4 || id == 5 || id == 6) "galera_04,galera_05,galera_06";
                 };
 
                 settings = {
@@ -138,6 +138,7 @@ let
 
       testScript = ''
         galera_01.start()
+        galera_01.succeed("galera_new_cluster")
         galera_01.wait_for_unit("mysql")
         galera_01.wait_for_open_port(3306)
         galera_01.succeed(
@@ -193,6 +194,7 @@ let
         galera_03.crash()
 
         galera_04.start()
+        galera_04.succeed("galera_new_cluster")
         galera_04.wait_for_unit("mysql")
         galera_04.wait_for_open_port(3306)
         galera_04.succeed(
