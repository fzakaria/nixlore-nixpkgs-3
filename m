From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pocket-id: wait for /healthz before db assertions
Date: Fri, 11 Dec 2026 18:59:36 +0000
Message-ID: <600960.patch.d1d76e193444@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960/commits/d1d76e1934441d08815870506f63dd6bbed49c4c
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pocket-id.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/pocket-id.nix b/nixos/tests/pocket-id.nix
index 5acbd9e5575d..56203b419f2a 100644
--- a/nixos/tests/pocket-id.nix
+++ b/nixos/tests/pocket-id.nix
@@ -70,7 +70,7 @@ in
     in
     ''
       machineSqlite.wait_for_unit("pocket-id.service")
-      machineSqlite.wait_for_open_port(${toString settingsSqlite.PORT})
+      machineSqlite.wait_until_succeeds("curl -sf http://localhost:${toString settingsSqlite.PORT}/healthz")
 
       backend_status = machineSqlite.succeed("curl -L -o /tmp/backend-output -w '%{http_code}' http://localhost:${toString settingsSqlite.PORT}/api/users/me")
       assert backend_status == "401"
@@ -81,7 +81,7 @@ in
 
 
       machinePostgres.wait_for_unit("pocket-id.service")
-      machinePostgres.wait_for_open_port(${toString settingsPostgres.PORT})
+      machinePostgres.wait_until_succeeds("curl -sf http://localhost:${toString settingsPostgres.PORT}/healthz")
 
       backend_status = machinePostgres.succeed("curl -L -o /tmp/backend-output -w '%{http_code}' http://localhost:${toString settingsPostgres.PORT}/api/users/me")
       assert backend_status == "401"
