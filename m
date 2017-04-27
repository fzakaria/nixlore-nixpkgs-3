From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Cleanup tahoe module
Date: Thu, 27 Apr 2017 16:44:10 +0000
Message-ID: <25271.patch.f7d228fedf1d@nixpkgs.nixlore.dev>
In-Reply-To: <25271@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271/commits/f7d228fedf1dd75fe5246bc5a338c01f85cdd4d6
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove useless escape of question mark
- Fix and quoting
- Add some '&&s' for correctness
---
 .../services/network-filesystems/tahoe.nix    | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 9815a5434ee3..0cafb8a6a1c6 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -237,14 +237,14 @@ in
               # arguments to $(tahoe start). The node directory must come first,
               # and arguments which alter Twisted's behavior come afterwards.
               ExecStart = ''
-                ${settings.package}/bin/tahoe start ${nodedir} -n -l- --pidfile=${pidfile}
+                ${settings.package}/bin/tahoe start "${nodedir}" -n -l- --pidfile="${pidfile}"
               '';
             };
             preStart = ''
-              if [ \! -d ${nodedir} ]; then
-                mkdir -p /var/db/tahoe-lafs
-                tahoe create-introducer ${nodedir}
-              fi
+              if [ ! -d "${nodedir}" ]; then
+                mkdir -p /var/db/tahoe-lafs &&
+                tahoe create-introducer "${nodedir}"
+              fi &&
 
               # Tahoe has created a predefined tahoe.cfg which we must now
               # scribble over.
@@ -252,7 +252,7 @@ in
               # we must do this on every prestart. Fixes welcome.
               # rm ${nodedir}/tahoe.cfg
               # ln -s /etc/tahoe-lafs/introducer-${node}.cfg ${nodedir}/tahoe.cfg
-              cp /etc/tahoe-lafs/introducer-${node}.cfg ${nodedir}/tahoe.cfg
+              cp /etc/tahoe-lafs/introducer-"${node}".cfg "${nodedir}"/tahoe.cfg
             '';
           });
         users.extraUsers = flip mapAttrs' cfg.introducers (node: _:
@@ -337,14 +337,14 @@ in
               # arguments to $(tahoe start). The node directory must come first,
               # and arguments which alter Twisted's behavior come afterwards.
               ExecStart = ''
-                ${settings.package}/bin/tahoe start ${nodedir} -n -l- --pidfile=${pidfile}
+                ${settings.package}/bin/tahoe start "${nodedir}" -n -l- --pidfile="${pidfile}"
               '';
             };
             preStart = ''
-              if [ \! -d ${nodedir} ]; then
-                mkdir -p /var/db/tahoe-lafs
-                tahoe create-node --hostname=localhost ${nodedir}
-              fi
+              if [ ! -d "${nodedir}" ]; then
+                mkdir -p /var/db/tahoe-lafs &&
+                tahoe create-node --hostname=localhost "${nodedir}"
+              fi &&
 
               # Tahoe has created a predefined tahoe.cfg which we must now
               # scribble over.
@@ -352,7 +352,7 @@ in
               # we must do this on every prestart. Fixes welcome.
               # rm ${nodedir}/tahoe.cfg
               # ln -s /etc/tahoe-lafs/${node}.cfg ${nodedir}/tahoe.cfg
-              cp /etc/tahoe-lafs/${node}.cfg ${nodedir}/tahoe.cfg
+              cp /etc/tahoe-lafs/"${node}".cfg "${nodedir}"/tahoe.cfg
             '';
           });
         users.extraUsers = flip mapAttrs' cfg.nodes (node: _:
