From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] mattermost service: Needs shared tmp to connect to postgresql
Date: Fri, 07 Oct 2016 08:54:13 +0000
Message-ID: <19319.patch.cceecbfa7dcb@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/cceecbfa7dcb47c0724e124c20bbe9b6e7dfa8a6
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mattermost.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index bf3a8eed6004..751c4e3cfadd 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -201,7 +201,6 @@ in
           Group = cfg.group;
           ExecStart = "${pkgs.mattermost}/bin/mattermost-platform";
           WorkingDirectory = "${cfg.statePath}";
-          PrivateTmp = true;
           Restart = "always";
           RestartSec = "10";
           LimitNOFILE = "49152";
