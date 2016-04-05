From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/60] taskd service: Add initialization script
Date: Tue, 05 Apr 2016 17:20:02 +0000
Message-ID: <14476.patch.e6ace2a76ad7@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/e6ace2a76ad7195e77629ac6c4846747ce23985f
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/taskserver.nix | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index d4948e39f9ea..ea79fae99f3a 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -191,7 +191,28 @@ in {
       after = [ "network.target" ];
 
       preStart = ''
-        mkdir -p ${cfg.dataDir}
+        mkdir -p "${cfg.dataDir}"
+
+        if [[ ! -e "${cfg.dataDir}/.is_initialized" ]]
+        then
+          ${pkgs.taskserver}/bin/taskd init
+          ${pkgs.taskserver}/pki/generate
+          for file in {{client,server}.{cert,key},server.crl,ca.cert}
+          do
+            cp $file.pem "${cfg.dataDir}/"
+            ${pkgs.taskserver}/bin/taskd config --force \
+              $file "${cfg.dataDir}/$file.pem"
+          done
+
+          ${pkgs.taskserver}/bin/taskd config --force log "${cfg.log}"
+          ${pkgs.taskserver}/bin/taskd config --force pid.file "${cfg.pidFile}"
+          ${pkgs.taskserver}/bin/taskd config --force server ${cfg.server.host}:${toString cfg.server.port}
+
+          touch "${cfg.dataDir}/.is_initialized"
+        else
+          # already initialized
+          echo "Taskd was initialized. Not initializing again"
+        fi
       '';
 
       environment = {
