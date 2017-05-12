From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] taiga service: fix migration
Date: Fri, 12 May 2017 19:03:15 +0000
Message-ID: <25744.patch.f4662d1eee02@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/f4662d1eee028843257db9e999fbc5336d542f9e
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/taiga.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/taiga.nix b/nixos/modules/services/web-apps/taiga.nix
index 4f11f769908d..9d935d684879 100644
--- a/nixos/modules/services/web-apps/taiga.nix
+++ b/nixos/modules/services/web-apps/taiga.nix
@@ -329,14 +329,14 @@ in
           PrivateDevices = true;
           PrivateTmp = mkIf (!useLocalDatabase) true;
           JoinsNamespaceOf = mkIf useLocalDatabase "postgresql.service";
-          TimeoutSec = 300;
+          TimeoutSec = 300; # initial ./manage.py migrate can take a while
         };
 
         preStart = ''
           set -x
-          cd ${taiga-back}/lib/python3.5/site-packages/taiga
           # BACK
           if ! [ -e ${cfg.statePath}/.back-initialized ]; then
+            cd ${taiga-back}/lib/python3.5/site-packages/
             ${taiga-back}/bin/manage.py compilemessages
             ${taiga-back}/bin/manage.py collectstatic --noinput
             touch ${cfg.statePath}/.back-initialized
@@ -351,6 +351,7 @@ in
           ''}
           # SEED DATABASE
           if ! [ -e ${cfg.statePath}/.db-seeded ]; then
+            cd ${taiga-back}/lib/python3.5/site-packages/
             ${taiga-back}/bin/manage.py migrate --noinput
             ${taiga-back}/bin/manage.py loaddata initial_user
             ${taiga-back}/bin/manage.py loaddata initial_project_templates
