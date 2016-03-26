From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] transmission: support ports < 1024 (needs systemd >= 229)
Date: Sat, 26 Mar 2016 18:22:33 +0000
Message-ID: <14227.patch.18770bfa4c7d@nixpkgs.nixlore.dev>
In-Reply-To: <14227@nixpkgs.nixlore.dev>
References: <14227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14227/commits/18770bfa4c7d8e4e421a8a08b4cdb0cb6b998b09
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 7272dae203de..d256a9c5d2d0 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -86,6 +86,8 @@ in
         ExecStartPre = ''
           ${pkgs.stdenv.shell} -c "chmod 770 ${homeDir} && mkdir -p ${settingsDir} ${downloadDir} ${incompleteDir} && rm -f ${settingsDir}/settings.json &&   cp -f ${settingsFile} ${settingsDir}/settings.json"
         '';
+        # allow to bind on ports below 1024
+        AmbientCapabilities = "cap_net_bind_service";
         ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --port ${toString config.services.transmission.port}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         User = "transmission";
