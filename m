From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add escapeShellArg
Date: Thu, 27 Apr 2017 16:44:11 +0000
Message-ID: <25271.patch.a40003262719@nixpkgs.nixlore.dev>
In-Reply-To: <25271@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271/commits/a40003262719e35ecb7d710bab69d8fb2af8fc5a
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure people can't inject shell code by accident.
---
 .../services/network-filesystems/tahoe.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 0cafb8a6a1c6..2be50d8492d0 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -237,13 +237,13 @@ in
               # arguments to $(tahoe start). The node directory must come first,
               # and arguments which alter Twisted's behavior come afterwards.
               ExecStart = ''
-                ${settings.package}/bin/tahoe start "${nodedir}" -n -l- --pidfile="${pidfile}"
+                ${settings.package}/bin/tahoe start "${lib.escapeShellArg nodedir}" -n -l- --pidfile="${lib.escapeShellArg pidfile}"
               '';
             };
             preStart = ''
-              if [ ! -d "${nodedir}" ]; then
+              if [ ! -d "${lib.escapeShellArg nodedir}" ]; then
                 mkdir -p /var/db/tahoe-lafs &&
-                tahoe create-introducer "${nodedir}"
+                tahoe create-introducer "${lib.escapeShellArg nodedir}"
               fi &&
 
               # Tahoe has created a predefined tahoe.cfg which we must now
@@ -252,7 +252,7 @@ in
               # we must do this on every prestart. Fixes welcome.
               # rm ${nodedir}/tahoe.cfg
               # ln -s /etc/tahoe-lafs/introducer-${node}.cfg ${nodedir}/tahoe.cfg
-              cp /etc/tahoe-lafs/introducer-"${node}".cfg "${nodedir}"/tahoe.cfg
+              cp /etc/tahoe-lafs/introducer-"${node}".cfg "${lib.escapeShellArg nodedir}"/tahoe.cfg
             '';
           });
         users.extraUsers = flip mapAttrs' cfg.introducers (node: _:
@@ -337,13 +337,13 @@ in
               # arguments to $(tahoe start). The node directory must come first,
               # and arguments which alter Twisted's behavior come afterwards.
               ExecStart = ''
-                ${settings.package}/bin/tahoe start "${nodedir}" -n -l- --pidfile="${pidfile}"
+                ${settings.package}/bin/tahoe start "${lib.escapeShellArg nodedir}" -n -l- --pidfile="${pidfile}"
               '';
             };
             preStart = ''
-              if [ ! -d "${nodedir}" ]; then
+              if [ ! -d "${lib.escapeShellArg nodedir}" ]; then
                 mkdir -p /var/db/tahoe-lafs &&
-                tahoe create-node --hostname=localhost "${nodedir}"
+                tahoe create-node --hostname=localhost "${lib.escapeShellArg nodedir}"
               fi &&
 
               # Tahoe has created a predefined tahoe.cfg which we must now
@@ -352,7 +352,7 @@ in
               # we must do this on every prestart. Fixes welcome.
               # rm ${nodedir}/tahoe.cfg
               # ln -s /etc/tahoe-lafs/${node}.cfg ${nodedir}/tahoe.cfg
-              cp /etc/tahoe-lafs/"${node}".cfg "${nodedir}"/tahoe.cfg
+              cp /etc/tahoe-lafs/"${node}".cfg "${lib.escapeShellArg nodedir}"/tahoe.cfg
             '';
           });
         users.extraUsers = flip mapAttrs' cfg.nodes (node: _:
