From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sillytavern: restart when configFile changes
Date: Sat, 29 Aug 2026 04:41:14 +0000
Message-ID: <557603.patch.021f12dbde5f@nixpkgs.nixlore.dev>
In-Reply-To: <557603@nixpkgs.nixlore.dev>
References: <557603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557603/commits/021f12dbde5ffe48b36d3f835c7549615804c7c2
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the configFile is not in the closure of the systemd unit, it does
not get restarted when it changes, but the service needs a restart to
pick up the changes.
---
 nixos/modules/services/web-apps/sillytavern.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
index c60380445b89..5a4765347c79 100644
--- a/nixos/modules/services/web-apps/sillytavern.nix
+++ b/nixos/modules/services/web-apps/sillytavern.nix
@@ -95,6 +95,7 @@ in
       description = "Silly Tavern";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ cfg.configFile ];
       # required by sillytavern's extension manager
       path = [ pkgs.gitMinimal ];
       environment.XDG_DATA_HOME = "%S";
