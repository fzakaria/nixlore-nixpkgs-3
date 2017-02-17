From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix mattermost systemd unit
Date: Fri, 17 Feb 2017 12:26:10 +0000
Message-ID: <22899.patch.e5aad7759ab3@nixpkgs.nixlore.dev>
In-Reply-To: <22899@nixpkgs.nixlore.dev>
References: <22899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22899/commits/e5aad7759ab38f208227767fd7af74c8f5462dd8
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #22860
---
 nixos/modules/services/web-apps/mattermost.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index bf3a8eed6004..b7f9c6fabe3d 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -201,7 +201,7 @@ in
           Group = cfg.group;
           ExecStart = "${pkgs.mattermost}/bin/mattermost-platform";
           WorkingDirectory = "${cfg.statePath}";
-          PrivateTmp = true;
+          PrivateTmp = false; # psql looks for unix domain socket in /tmp
           Restart = "always";
           RestartSec = "10";
           LimitNOFILE = "49152";
