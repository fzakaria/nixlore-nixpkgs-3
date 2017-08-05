From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix error when neither `password` nor `passwordFile` are set in gogs service definition is set
Date: Sat, 05 Aug 2017 05:11:25 +0000
Message-ID: <27950.patch.2745c0d7574c@nixpkgs.nixlore.dev>
In-Reply-To: <27950@nixpkgs.nixlore.dev>
References: <27950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27950/commits/2745c0d7574cf3d7fede661a3b4007c7c9470ef7
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gogs.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index ad2e36d04d53..1ca94581a707 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -205,10 +205,13 @@ in
           fi
 
           KEY=$(head -n1 ${secretKey})
-          DBPASS=$(head -n1 ${cfg.database.passwordFile})
           sed -e "s,#secretkey#,$KEY,g" \
-              -e "s,#dbpass#,$DBPASS,g" \
               -i ${runConfig}
+          ${optionalString (cfg.database.password != "") ''
+          DBPASS=$(head -n1 ${cfg.database.passwordFile})
+          sed -e "s,#dbpass#,$DBPASS,g" \
+              -i ${runConfig}
+          ''}
           chmod 440 ${runConfig} ${secretKey}
         ''}
 
