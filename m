From: "snylonue" <snylonue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/suwayomi-server: use LoadCredential to load password
Date: Sat, 15 Nov 2025 02:37:59 +0000
Message-ID: <461794.patch.58d4f470559f@nixpkgs.nixlore.dev>
In-Reply-To: <461794@nixpkgs.nixlore.dev>
References: <461794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461794/commits/58d4f470559f180ec27ccef24e697253e3ebf439
X-GitHub-Login: snylonue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/suwayomi-server.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index 0041ee9f7860..c36e5b502312 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -218,7 +218,7 @@ in
 
         script = ''
           ${lib.optionalString cfg.settings.server.basicAuthEnabled ''
-            export TACHIDESK_SERVER_BASIC_AUTH_PASSWORD="$(<${cfg.settings.server.basicAuthPasswordFile})"
+            export TACHIDESK_SERVER_BASIC_AUTH_PASSWORD="$(cat "$CREDENTIALS_DIRECTORY/TACHIDESK_SERVER_BASIC_AUTH_PASSWORD")"
           ''}
           ${lib.getExe pkgs.envsubst} -i ${configFile} -o ${cfg.dataDir}/.local/share/Tachidesk/server.conf
           ${lib.getExe cfg.package} -Dsuwayomi.tachidesk.config.server.rootDir=${cfg.dataDir}
@@ -232,6 +232,10 @@ in
           Restart = "on-failure";
 
           StateDirectory = mkIf (cfg.dataDir == "/var/lib/suwayomi-server") "suwayomi-server";
+
+          LoadCredential = mkIf cfg.settings.server.basicAuthEnabled [
+            "TACHIDESK_SERVER_BASIC_AUTH_PASSWORD:${cfg.settings.server.basicAuthPasswordFile}"
+          ];
         };
       };
   };
