From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nzbget: cfg.dataDir should be owned by cfg.user/cfg.group
Date: Wed, 03 Apr 2019 09:34:09 +0000
Message-ID: <58916.patch.7649f2ac7fed@nixpkgs.nixlore.dev>
In-Reply-To: <58916@nixpkgs.nixlore.dev>
References: <58916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58916/commits/7649f2ac7fed8bb9493a225815c20fbf012577df
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes ensure, via the preStart script, that the dataDir is
present and owned by the user & group that nzbget has been configured
to run with.

Without this, the service fails during the startup script and data is
unable to be written to the directory, if the directory isn't owned by
the user under which the service is running.
---
 nixos/modules/services/misc/nzbget.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 1c5d354032b2..2b885baf3b82 100644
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
@@ -61,6 +61,10 @@ in {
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
