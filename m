From: "Christopher Singley" <csingley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] rtorrent service - cosmetics to align closer with Arch's wiki
Date: Fri, 27 Oct 2017 04:23:29 +0000
Message-ID: <30850.patch.eec11ce92996@nixpkgs.nixlore.dev>
In-Reply-To: <30850@nixpkgs.nixlore.dev>
References: <30850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30850/commits/eec11ce92996431d7117e6e430f895cf14919dad
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/rtorrent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index aa91bd3e3846..f7405e853fad 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -64,11 +64,11 @@ in
         KillMode = "none";
         User = cfg.user;
         Group = cfg.group;
-        PermissionsStartOnly = "true";
-        ExecStart = "${pkgs.tmux}/bin/tmux new-session -s rtorrent -n rtorrent -d -c ${cfg.dataDir} ${cfg.package}/bin/rtorrent -n -o import=${cfg.configFile}";
+        ExecStart = "${pkgs.tmux}/bin/tmux new-session -c ${cfg.dataDir} -s rtorrent -n rtorrent -d ${cfg.package}/bin/rtorrent -n -o import=${cfg.configFile}";
         ExecStop = "${pkgs.bash}/bin/bash -c \"${pkgs.tmux}/bin/tmux send-keys -t rtorrent C-q && while pidof rtorrent > /dev/null; do sleep 0.5; done\"";
         WorkingDirectory = "${cfg.dataDir}";
         Restart = "on-failure";
+        PermissionsStartOnly = "true";
       };
 
       preStart = ''
