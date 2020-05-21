From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minecraft-server: allow update script to be called from nixpkgs root
Date: Thu, 21 May 2020 12:35:31 +0000
Message-ID: <88514.patch.b96e5f5d50bd@nixpkgs.nixlore.dev>
In-Reply-To: <88514@nixpkgs.nixlore.dev>
References: <88514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88514/commits/b96e5f5d50bd0f9d2d82d42732c4e07cba7c0fc9
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-server/update.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft-server/update.sh b/pkgs/games/minecraft-server/update.sh
index b065fbf2985a..433a12a9caf6 100755
--- a/pkgs/games/minecraft-server/update.sh
+++ b/pkgs/games/minecraft-server/update.sh
@@ -1,6 +1,8 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl jq common-updater-scripts
 
+BASEDIR="$(dirname "$0")"
+
 # get current release version
 versions=$(curl -s 'https://launchermeta.mojang.com/mc/game/version_manifest.json')
 version=$(echo $versions | jq .latest.release)
@@ -14,6 +16,6 @@ url=$(echo $versions | jq .url)
 echo $version: $url:$sha1
 
 # change default.nix
-sed -i "s/version = \"[0-9.]*\";/version = ${version};/g" default.nix
-sed -i "s+url = \"[a-zA-Z0-9/:.]*/server.jar\";+url = $url;+g" default.nix
-sed -i "s/sha1 = \"[a-zA-Z0-9]*\";/sha1 = ${sha1};/g" default.nix
+sed -i "s/version = \"[0-9.]*\";/version = ${version};/g" "$BASEDIR/default.nix"
+sed -i "s+url = \"[a-zA-Z0-9/:.]*/server.jar\";+url = $url;+g" "$BASEDIR/default.nix"
+sed -i "s/sha1 = \"[a-zA-Z0-9]*\";/sha1 = ${sha1};/g" "$BASEDIR/default.nix"
