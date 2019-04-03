From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nzbget: cfg.configFile/cfg.dataDir owned by cfg.user/cfg.group
Date: Wed, 03 Apr 2019 11:35:34 +0000
Message-ID: <58928.patch.809b026e9595@nixpkgs.nixlore.dev>
In-Reply-To: <58928@nixpkgs.nixlore.dev>
References: <58928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58928/commits/809b026e959511c993d60cb7b01c88249b812fee
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes ensure, via the preStart script, that the configFile and
dataDir are owned by the user & group that nzbget has been configured
to run with.

Without this, when the config template is copied over to facilitate
initial startup, it's done so with root permissions. This causes the
service to fail during the startup script (grep is used to inspect the
file for some values). The dataDir is similar circumstances; without
these changes, it's created with root permissions, which means the
service cannot read or write data there, if it's running as a
different user.
---
 nixos/modules/services/misc/nzbget.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 6ab98751c57b..2b885baf3b82 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -20,7 +20,7 @@ in {
       dataDir = mkOption {
         type = types.str;
         default = "/var/lib/nzbget";
-        description = "The directory where NZBGet stores its configuration files.";
+        description = "The directory where NZBGet stores its configuration files. (If this doesn't exist, it will be created.)";
       };
 
       openFirewall = mkOption {
@@ -61,10 +61,14 @@ in {
         p7zip
       ];
       preStart = ''
+        if [ ! -d ${cfg.dataDir} ]; then
+          echo "${cfg.dataDir} directory not found. Creating it."
+          install -d -o ${cfg.user} -g ${cfg.group} ${cfg.dataDir}
+        fi
         cfgtemplate=${cfg.package}/share/nzbget/nzbget.conf
         if [ ! -f ${cfg.configFile} ]; then
           echo "${cfg.configFile} not found. Copying default config $cfgtemplate to ${cfg.configFile}"
-          install -m 0700 $cfgtemplate ${cfg.configFile}
+          install -o ${cfg.user} -g ${cfg.group} -m 0700 $cfgtemplate ${cfg.configFile}
           echo "Setting temporary \$MAINDIR variable in default config required in order to allow nzbget to complete initial start"
           echo "Remember to change this to a proper value once NZBGet startup has been completed"
           sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' ${cfg.configFile}
