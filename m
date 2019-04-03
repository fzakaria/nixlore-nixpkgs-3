From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nzbget: cfg.configFile should be owned by cfg.user/cfg.group
Date: Wed, 03 Apr 2019 09:34:08 +0000
Message-ID: <58916.patch.9b0d70177fd0@nixpkgs.nixlore.dev>
In-Reply-To: <58916@nixpkgs.nixlore.dev>
References: <58916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58916/commits/9b0d70177fd05bb9acf89ad305a660277c2e85c3
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes ensure, via the preStart script, that the configFile is
owned by the user & group that nzbget has been configured to run with.
Without this, when the config template is copied over to facilitate
initial startup, it's done so with root permissions. This causes the
service to fail during the startup script (grep is used to inspect the
file for some values).
---
 nixos/modules/services/misc/nzbget.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 6ab98751c57b..1c5d354032b2 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -64,7 +64,7 @@ in {
         cfgtemplate=${cfg.package}/share/nzbget/nzbget.conf
         if [ ! -f ${cfg.configFile} ]; then
           echo "${cfg.configFile} not found. Copying default config $cfgtemplate to ${cfg.configFile}"
-          install -m 0700 $cfgtemplate ${cfg.configFile}
+          install -o ${cfg.user} -g ${cfg.group} -m 0700 $cfgtemplate ${cfg.configFile}
           echo "Setting temporary \$MAINDIR variable in default config required in order to allow nzbget to complete initial start"
           echo "Remember to change this to a proper value once NZBGet startup has been completed"
           sed -i -e 's/MainDir=.*/MainDir=\/tmp/g' ${cfg.configFile}
