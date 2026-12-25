From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redis: 8.2.0 -> 8.2.1
Date: Fri, 25 Dec 2026 20:58:31 +0000
Message-ID: <607393.patch.357271fd6780@nixpkgs.nixlore.dev>
In-Reply-To: <607393@nixpkgs.nixlore.dev>
References: <607393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607393/commits/357271fd67809c7c2bc69fde5c03fbf3dd617696
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225205831.m_DwLtOW4lhpFA-RVoV2bqrSa6UP6vC8pmb_VnWtAM4@z>

Diff: https://github.com/redis/redis-py/compare/v8.2.0...v8.2.1

Changelog: https://github.com/redis/redis-py/releases/tag/v8.2.1
---
 pkgs/development/python-modules/redis/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index 969e8cb87ef1..d73a4e2356cd 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redis";
-  version = "8.2.0";
+  version = "8.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ewB5lI8Db6voz4AQmatsYRtUcdba4q27MBNU9uEFeXg=";
+    hash = "sha256-HbKw9KUdzarUxTt+YMYxNuYB2h6flz3Pa1jWhqmMi7w=";
   };
 
   build-system = [ hatchling ];
@@ -113,7 +113,11 @@ buildPythonPackage (finalAttrs: {
     "tests/test_credentials.py"
     # connect to the internet
     "tests/test_asyncio/test_scenario/test_maint_notifications.py"
+    "tests/test_asyncio/test_scenario/test_maint_notifications_cmd_execution.py"
+    "tests/test_asyncio/test_scenario/test_maint_operations_sch_off.py"
     "tests/test_scenario/test_maint_notifications.py"
+    "tests/test_scenario/test_maint_notifications_cmd_execution.py"
+    "tests/test_scenario/test_maint_operations_sch_off.py"
     "tests/test_scenario/test_pubsub.py"
   ];
 
