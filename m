From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] allow operation as non-root user
Date: Thu, 15 Oct 2015 14:53:26 +0000
Message-ID: <10401.patch.ddc89a83bfc3@nixpkgs.nixlore.dev>
In-Reply-To: <10401@nixpkgs.nixlore.dev>
References: <10401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10401/commits/ddc89a83bfc37969c33334b551bd24ca2f70de06
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index bef0e65e8267..e0fd8309be6f 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -198,11 +198,11 @@ in
                 if [ "$(id -u)" = 0 ]; then
                   chown -R postgres ${cfg.dataDir}
                   su -s ${pkgs.stdenv.shell} postgres -c 'initdb -U root'
-                  touch "${cfg.dataDir}/.first_startup"
                 else
                   # For non-root operation.
                   initdb
                 fi
+                touch "${cfg.dataDir}/.first_startup"
             fi
 
             ln -sfn "${configFile}" "${cfg.dataDir}/postgresql.conf"
