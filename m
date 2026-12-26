From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos.prefect: wait for pool to be created
Date: Sat, 26 Dec 2026 08:03:10 +0000
Message-ID: <607549.patch.22a607b12eb5@nixpkgs.nixlore.dev>
In-Reply-To: <607549@nixpkgs.nixlore.dev>
References: <607549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607549/commits/22a607b12eb5e8929a8ef36b333da4a440f09785
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/prefect.nix | 4 ++++
 nixos/tests/prefect.nix                       | 9 ++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/scheduling/prefect.nix b/nixos/modules/services/scheduling/prefect.nix
index c68d5bed3cc0..e5c1b7fc5580 100644
--- a/nixos/modules/services/scheduling/prefect.nix
+++ b/nixos/modules/services/scheduling/prefect.nix
@@ -239,6 +239,10 @@ in
               --type process \
               --install-policy ${poolCfg.installPolicy}
           '';
+          # The worker creates the pool on its first sync. Without this, that
+          # sync lands while the server is still migrating, then retries a
+          # whole heartbeat later.
+          ExecStartPre = "${lib.getExe cfg.package} server status --wait --timeout 60";
           Restart = "always";
         };
       };
diff --git a/nixos/tests/prefect.nix b/nixos/tests/prefect.nix
index 119692cb76ed..cc1a8c291000 100644
--- a/nixos/tests/prefect.nix
+++ b/nixos/tests/prefect.nix
@@ -59,7 +59,14 @@ in
     with subtest("worker registers its pool against the local api"):
         machine.wait_for_unit("prefect-worker-default.service")
         machine.wait_until_succeeds(
-            "curl -sSf http://127.0.0.1:${toString mainPort}/api/work_pools/default",
+            "curl -sSfo /dev/null http://127.0.0.1:${toString mainPort}/api/work_pools/default 2>/dev/null",
+            timeout=dt.timedelta(seconds=180),
+        )
+        # The worker created the pool; assert it also checked in as a worker.
+        machine.wait_until_succeeds(
+            "curl -sSf -X POST -H 'Content-Type: application/json' -d '{}' "
+            "http://127.0.0.1:${toString mainPort}/api/work_pools/default/workers/filter "
+            "2>/dev/null | grep -q '\"name\"'",
             timeout=dt.timedelta(seconds=60),
         )
 
