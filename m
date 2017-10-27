From: "Christopher Singley" <csingley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] Fixed systemd.services.rtorrent.path; removed PermissionsStartOnly.
Date: Fri, 27 Oct 2017 04:23:30 +0000
Message-ID: <30850.patch.4a13a17031a0@nixpkgs.nixlore.dev>
In-Reply-To: <30850@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850/commits/4a13a17031a0b251dffd4c624353081143a69cd4
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtorrent dataDir now interpreted as rtorrent user $HOME, and created via
useradd to avoid ExecPreStart being run as root.
---
 nixos/modules/services/torrent/rtorrent.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index f7405e853fad..4a763febf779 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -48,7 +48,12 @@ in
       rtorrent = { gid = 276; };
     };
     users.extraUsers = mkIf (cfg.user == "rtorrent") {
-      rtorrent = { uid = 276; group = cfg.group; shell = pkgs.bashInteractive; };
+      rtorrent = {
+        uid = 276; group = cfg.group;
+        shell = pkgs.bashInteractive;
+        home = cfg.dataDir;
+        createHome = true;
+      };
     };
 
     systemd.services.rtorrent = {
@@ -59,25 +64,20 @@ in
       ];
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      # N.B. our default rtorrent.rc uses bash, which needs to be on the $PATH
+      path = [ cfg.package pkgs.tmux pkgs.bash pkgs.procps ];
       serviceConfig = {
         Type = "forking";
         KillMode = "none";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.tmux}/bin/tmux new-session -c ${cfg.dataDir} -s rtorrent -n rtorrent -d ${cfg.package}/bin/rtorrent -n -o import=${cfg.configFile}";
-        ExecStop = "${pkgs.bash}/bin/bash -c \"${pkgs.tmux}/bin/tmux send-keys -t rtorrent C-q && while pidof rtorrent > /dev/null; do sleep 0.5; done\"";
+        ExecStart = "${pkgs.tmux}/bin/tmux new-session -c ${cfg.dataDir} -s rtorrent -n rtorrent -d rtorrent -n -o import=${cfg.configFile}";
+        ExecStop = "${pkgs.bash}/bin/bash -c \"tmux send-keys -t rtorrent C-q && while pidof rtorrent > /dev/null; do sleep 0.5; done\"";
         WorkingDirectory = "${cfg.dataDir}";
         Restart = "on-failure";
-        PermissionsStartOnly = "true";
       };
 
       preStart = ''
-test -d "${cfg.dataDir}" || {
-  echo "Creating initial rtorrent data directory in \"${cfg.dataDir}\"."
-  mkdir -p "${cfg.dataDir}"
-  chown ${cfg.user}:${cfg.group} "${cfg.dataDir}"
-}
-
 test -f "${cfg.configFile}" || {
   echo "creating default rtorrent config file at \"${cfg.configFile}\"."
   cat > "${cfg.configFile}" << EOF
