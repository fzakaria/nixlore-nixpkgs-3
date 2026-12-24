From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] mariadb: fix galera_new_cluster on NixOS
Date: Thu, 24 Dec 2026 09:40:55 +0000
Message-ID: <606832.patch.dc1b8d6cea86@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/dc1b8d6cea862cccf81f172728c4ef39700c10ea
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094055.06C40GUgeLPw6F5uI0mZOHhsqgtzDm56wg884m2aOZc@z>

NixOS passes the Galera bootstrap flag through the systemd manager
environment. The upstream helper instead writes a file that the service
does not read, in a runtime directory absent while mysql is stopped.

Keep the upstream help text and replace the bootstrap sequence with
set-environment and a restart of mysql.service. Clear the flag on exit
or interruption without masking startup failures. This avoids adding
EnvironmentFile integration to the NixOS module.

Assisted-by: OpenAI Codex (GPT-6)
(cherry picked from commit 9a5c2b065c9cd8db06ea83806ca0898407cf81fb)
---
 pkgs/servers/sql/mariadb/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 97f342a1b2e3..126a521dee83 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -310,8 +310,15 @@ let
         propagatedBuildInputs = lib.optional withNuma numactl;
 
         postPatch = ''
-          substituteInPlace scripts/galera_new_cluster.sh \
-            --replace ":-mariadb" ":-mysql"
+          # Pass the bootstrap flag through systemd's manager environment.
+          sed -i '/^# INSTALL_RUNDIR/,$d; /^echo _WSREP_NEW_CLUSTER/,$d' scripts/galera_new_cluster.sh
+          cat >> scripts/galera_new_cluster.sh <<'EOF'
+          trap 'systemctl unset-environment _WSREP_NEW_CLUSTER' EXIT
+          trap 'exit 1' HUP INT TERM
+
+          systemctl set-environment _WSREP_NEW_CLUSTER=--wsrep-new-cluster &&
+              systemctl restart "''${1:-mysql.service}"
+          EOF
         '';
 
         cmakeFlags =
