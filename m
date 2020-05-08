From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tt-rss.service: set syslogidentifier
Date: Fri, 08 May 2020 12:12:32 +0000
Message-ID: <87261.patch.8fc8eec0e769@nixpkgs.nixlore.dev>
In-Reply-To: <87261@nixpkgs.nixlore.dev>
References: <87261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87261/commits/8fc8eec0e769a32bfd056106f42abe70c0af5dd8
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tt-rss.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 831687e1161f..2ea9537b93de 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -636,6 +636,7 @@ let
           StandardError = "syslog";
           Restart = "on-failure";
           RestartSec = "60";
+          SyslogIdentifier = "tt-rss";
         };
 
         wantedBy = [ "multi-user.target" ];
