From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openfga: enable tests
Date: Sat, 17 Oct 2026 06:12:11 +0000
Message-ID: <575139.patch.0945eb683f44@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/0945eb683f446b866b90d494a9731e4dff929273
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openfga/package.nix | 34 +++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 4e9b2e4f0ba9..6fa3755cd894 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -37,8 +37,38 @@ buildGoModule (finalAttrs: {
       "-X ${buildInfoPkg}.Date=19700101"
     ];
 
-  # Tests depend on docker
-  doCheck = false;
+  # tests that start mysql and postgres containers through docker
+  excludedPackages = [
+    "pkg/storage/mysql"
+    "pkg/storage/postgres"
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestCheckMySQL"
+        "TestCheckPostgres"
+        "TestContainerLifecycle_PullAndExec"
+        "TestExecCommand_Fail"
+        "TestListObjectsMySQL"
+        "TestListObjectsPostgres"
+        "TestListUsersMySQL"
+        "TestListUsersPostgres"
+        "TestMatrixMysql"
+        "TestMatrixPostgres"
+        "TestMigrateCommandRollbacks"
+        "TestPullImage"
+        "TestReleasesConnections"
+        "TestServerMetricsReporting"
+        "TestServerNotReadyDueToDatastoreRevision"
+        "TestServerWithMySQLDatastore"
+        "TestServerWithMySQLDatastoreAndExplicitCredentials"
+        "TestServerWithPostgresDatastore"
+        "TestServerWithPostgresDatastoreAndExplicitCredentials"
+        "TestValidationResult"
+      ];
+    in
+    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})$" ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd openfga \
