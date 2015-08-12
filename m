From: "rohitasva" <rohitasva.rohitasva@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Updated prestart to look for first start file
Date: Wed, 12 Aug 2015 17:48:58 +0000
Message-ID: <9222.patch.9381975de3d0@nixpkgs.nixlore.dev>
In-Reply-To: <9222@nixpkgs.nixlore.dev>
References: <9222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9222/commits/9381975de3d0fd1580df6b1c2634d7d4980e1798
X-GitHub-Login: rohitasva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index bae088c6610e..6b8f247e79e4 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -198,6 +198,8 @@ in
                 if [ "$(id -u)" = 0 ]; then
                   chown -R postgres ${cfg.dataDir}
                   su -s ${pkgs.stdenv.shell} postgres -c 'initdb -U root'
+		  rm -f ${cfg.dataDir}/*.conf
+                  touch "${cfg.dataDir}/.first_startup"
                 else
                   # For non-root operation.
                   initdb
