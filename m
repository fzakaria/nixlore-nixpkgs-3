From: "Christopher Singley" <csingley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] nixos/rtorrent: add rtorrent tmux service (system and user)
Date: Fri, 27 Oct 2017 04:23:45 +0000
Message-ID: <30850.patch.11e4b5b378e1@nixpkgs.nixlore.dev>
In-Reply-To: <30850@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850/commits/11e4b5b378e190af7859f7c0d6c6a757205ec5f1
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/rtorrent.nix | 48 ++++++++++++++++-----
 1 file changed, 38 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index a0caea232f56..c9fe44d9c232 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -37,13 +37,37 @@ in
     dataDir = mkOption {
       type = types.str;
       default = "/var/lib/rtorrent";
-      description = "The directory where rtorrent stores its data files.";
+      description = ''
+        If enabled as a system service, the directory where rtorrent stores its data files.
+        If installed as a user service, this value is ignored.
+      '';
     };
 
     configFile = mkOption {
       type = types.str;
       default = "/var/lib/rtorrent/rtorrent.rc";
-      description = "The location of rtorrent's config file.";
+      description = ''
+        If enabled as a system service, the location of rtorrent's config file.
+        If installed as a user service, this value is ignored.
+      '';
+    };
+
+    userDataDir = mkOption {
+      type = types.str;
+      default = "rtorrent";
+      description = ''
+        If installed as a user service, the directory where rtorrent stores its data files relative to $HOME.
+        If enabled as a system service, this value is ignored.
+      '';
+    };
+
+    userConfigFile = mkOption {
+      type = types.str;
+      default = ".rtorrent.rc";
+      description = ''
+        If installed as a user service, the location of rtorrent's config file relative to $HOME.
+        If enabled as a system service, this value is ignored.
+      '';
     };
 
     user = mkOption {
@@ -74,7 +98,7 @@ in
 
   config = mkIf (cfg.enable || cfg.install) {
     users.groups = mkIf (cfg.enable && cfg.group == "rtorrent") {
-      rtorrent.gid = config.ids.gids.rtorrent; 
+      rtorrent.gid = config.ids.gids.rtorrent;
     };
     users.extraUsers = mkIf (cfg.enable && cfg.user == "rtorrent") {
       rtorrent = {
@@ -113,18 +137,22 @@ in
       # Default rtorrent.rc (in preStart) uses bash, which needs to be on the $PATH
       path = [ cfg.package pkgs.tmux pkgs.bash pkgs.procps ];
       preStart = ''
-      if test -e $HOME/rtorrent/.session/rtorrent.lock && test -z `pidof rtorrent`; then
-        rm -f $HOME/rtorrent/.session/rtorrent.lock
+      test -d $HOME/${cfg.userDataDir} || {
+        echo "Creating rtorrent data directory at $HOME/${cfg.userDataDir}."
+        mkdir $HOME/${cfg.userDataDir}
+      }
+      if test -e $HOME/${cfg.userDataDir}/.session/rtorrent.lock && test -z `pidof rtorrent`; then
+        rm -f $HOME/${cfg.userDataDir}/.session/rtorrent.lock
       fi
       
-      test -f $HOME/.rtorrent.rc || {
-        echo "creating default rtorrent config file at $HOME/.rtorrent.rc."
-        cat > $HOME/.rtorrent.rc << EOF
-      '' + replaceStrings [ "/home/USERNAME" ] [ "$HOME" ] (readFile ./rtorrent.rc) + "\nEOF\n}";
+      test -f $HOME/${cfg.userConfigFile} || {
+        echo "creating default rtorrent config file at $HOME/${cfg.userConfigFile}."
+        cat > $HOME/${cfg.userConfigFile} << EOF
+      '' + replaceStrings [ "/home/USERNAME/rtorrent" ] [ "$HOME/${cfg.userDataDir}" ] (readFile ./rtorrent.rc) + "\nEOF\n}";
       environment = { HOME = "%h"; };
       serviceConfig = {
         Type = "forking";
-        ExecStart = "${pkgs.tmux}/bin/tmux -L rtorrent new-session -s rt -n rtorrent -d rtorrent";
+        ExecStart = "${pkgs.tmux}/bin/tmux -L rtorrent new-session -s rt -n rtorrent -d rtorrent -n -o import=%h/${cfg.userConfigFile}";
         ExecStop = "${pkgs.bash}/bin/bash -c \"tmux -L rtorrent send-keys -t rt:rtorrent.0 C-q; while pidof rtorrent > /dev/null; do echo stopping rtorrent...; sleep 1; done\"";
         Restart = "on-failure";
       };
