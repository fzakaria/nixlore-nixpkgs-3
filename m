From: "Alex Whitt" <alexwhitt1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nzbget: Refactor dataDir management into systemd config
Date: Thu, 29 Nov 2018 15:25:30 +0000
Message-ID: <51235.patch.8ddaec9e6d16@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235/commits/8ddaec9e6d1677bccd3586ba30eee4cd6a115f1c
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index b9f1ad101d1c..5ddc68faf941 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -48,21 +48,14 @@ in {
       ];
       preStart = ''
         cfgtemplate=${cfg.package}/share/nzbget/nzbget.conf
-        if [ ! -d ${dataDir} ]; then
-          echo "Creating nzbget data directory in ${dataDir}"
-          mkdir -p ${dataDir}
-        fi
         if [ ! -f ${cfg.configFile} ]; then
           echo "${cfg.configFile} not found. Copying default config $cfgtemplate to ${cfg.configFile}"
-          cp $cfgtemplate ${cfg.configFile}
-          echo "Setting ${cfg.configFile} permissions to 0700 (needs to be written and contains plaintext credentials)"
-          chmod 0700 ${cfg.configFile}
+          install -m 0700 $cfgtemplate ${cfg.configFile}
           echo "Setting temporary \$MAINDIR variable in default config required in order to allow nzbget to complete initial start"
           echo "Remember to change this to a proper value once NZBGet startup has been completed"
           sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' ${cfg.configFile}
         fi
-        echo "Ensuring proper ownership of ${dataDir} (${cfg.user}:${cfg.group})."
-        chown -R ${cfg.user}:${cfg.group} ${dataDir}
+        echo "DONE"
       '';
 
       script = ''
@@ -83,6 +76,8 @@ in {
       '';
 
       serviceConfig = {
+        StateDirectory = dataDir;
+        StateDirectoryMode = "0700";
         Type = "forking";
         User = cfg.user;
         Group = cfg.group;
