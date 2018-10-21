From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/munge: do not create unnecessary log dir
Date: Sun, 21 Oct 2018 18:47:43 +0000
Message-ID: <48791.patch.e3a86019d641@nixpkgs.nixlore.dev>
In-Reply-To: <48791@nixpkgs.nixlore.dev>
References: <48791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48791/commits/e3a86019d6413000ed915b09cc7b23e9846d925e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/var/log/munge is not used. All log messages go to syslog
---
 nixos/modules/services/security/munge.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
index 5bca15833544..fda864f2c30a 100644
--- a/nixos/modules/services/security/munge.nix
+++ b/nixos/modules/services/security/munge.nix
@@ -53,8 +53,6 @@ in
         chmod 0700 ${cfg.password}
         mkdir -p /var/lib/munge -m 0711
         chown -R munge:munge /var/lib/munge
-        mkdir -p /var/log/munge -m 0700
-        chown -R munge:munge /var/log/munge
         mkdir -p /run/munge -m 0755
         chown -R munge:munge /run/munge
       '';
