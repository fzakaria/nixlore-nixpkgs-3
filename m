From: "John Boehr" <jbboehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Integrate changes recommended by @bdarnell
Date: Tue, 10 Apr 2018 01:48:05 +0000
Message-ID: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
In-Reply-To: <38665@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665/commits/79fbbb3f7e7a4fe104a4c38b967e04d135108ecd
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Require that either insecure or certsDir be specified
* Escape percents in arguments to systemd
* Use Type=notify in systemd unit to improve startup process
---
 nixos/modules/services/databases/cockroachdb.nix | 16 ++++++++++++----
 nixos/tests/cockroachdb.nix                      |  2 +-
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
index 9d998099acba..374b522695cb 100644
--- a/nixos/modules/services/databases/cockroachdb.nix
+++ b/nixos/modules/services/databases/cockroachdb.nix
@@ -8,6 +8,13 @@ let
 
   cockroachdb = cfg.package;
 
+  escape = builtins.replaceStrings ["%"] ["%%"];
+
+  secureArg = insecure: certsDir:
+    if insecure then "--insecure " else
+    if (!isNull certsDir) then "--certs-dir=${certsDir} " else
+    throw  "error: cockroachdb must specify either insecure or certsDir";
+
 in
 
 {
@@ -66,7 +73,7 @@ in
 
       insecure = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = "Run in insecure mode.";
       };
 
@@ -146,13 +153,14 @@ in
           '';
 
         serviceConfig =
-          { ExecStart = "${cockroachdb}/bin/cockroach start --logtostderr --cache=${cfg.cache} "
+          { ExecStart = "${cockroachdb}/bin/cockroach start --logtostderr --cache='${escape cfg.cache}' "
                       + "--http-host=${cfg.httpHost} --http-port=${toString cfg.httpPort} "
-                      + "--max-sql-memory=${cfg.maxSqlMemory} --port=${toString cfg.port} "
+                      + "--max-sql-memory='${escape cfg.maxSqlMemory}' --port=${toString cfg.port} "
                       + (optionalString (!isNull cfg.host) "--host=${cfg.host} ")
                       + (optionalString (!isNull cfg.join) "--join=${cfg.join} ")
-                      + (if cfg.insecure then "--insecure " else "--certs-dir=${cfg.certsDir} ")
+                      + (secureArg cfg.insecure cfg.certsDir)
                       + "--store=${cfg.dataDir} ";
+            Type = "notify";
             User = cfg.user;
             PermissionsStartOnly = true;
           };
diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
index 6af61e110160..31244980e87c 100644
--- a/nixos/tests/cockroachdb.nix
+++ b/nixos/tests/cockroachdb.nix
@@ -11,6 +11,7 @@ import ./make-test.nix ({ pkgs, ...} : {
       {
         services.cockroachdb.enable = true;
         services.cockroachdb.package = pkgs.cockroachdb;
+        services.cockroachdb.insecure = true;
       };
   };
 
@@ -18,7 +19,6 @@ import ./make-test.nix ({ pkgs, ...} : {
     startAll;
 
     $master->waitForUnit("cockroachdb");
-    $master->sleep(10); # Hopefully this is long enough!!
     $master->succeed("cockroach sql --insecure -e 'SHOW ALL CLUSTER SETTINGS'");
   '';
 })
