From: "Marius Bergmann" <marius@yeai.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: fix directory permissions
Date: Tue, 17 Apr 2018 06:33:49 +0000
Message-ID: <39043.patch.39046e8adcfc@nixpkgs.nixlore.dev>
In-Reply-To: <39043@nixpkgs.nixlore.dev>
References: <39043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39043/commits/39046e8adcfccf42358d4bdd270b6a651e8098cb
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tt-rss expects several directories to be writable by the application user, which
was not the case. I fixed this by adjusting the permissions in the preStart
script. In addition, I explicitly configured the directories to be in the state directory.
---
 nixos/modules/services/web-apps/tt-rss.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 8f7a56189a07..65648b307e00 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -6,9 +6,9 @@ let
 
   configVersion = 26;
 
-  cacheDir = "cache";
-  lockDir = "lock";
-  feedIconsDir = "feed-icons";
+  cacheDir = "${cfg.root}/cache";
+  lockDir = "${cfg.root}/lock";
+  feedIconsDir = "${cfg.root}/feed-icons";
 
   dbPort = if cfg.database.port == null
     then (if cfg.database.type == "pgsql" then 5432 else 3306)
@@ -520,6 +520,22 @@ let
           ln -sf "${tt-rss-config}" "${cfg.root}/config.php"
           chown -R "${cfg.user}" "${cfg.root}"
           chmod -R 755 "${cfg.root}"
+
+          chown -R ${cfg.user}:nginx \
+            "${cacheDir}/export" \
+            "${cacheDir}/images" \
+            "${cacheDir}/js" \
+            "${cacheDir}/upload" \
+            "${feedIconsDir}" \
+            "${lockDir}"
+
+          chmod -R g+w \
+            "${cacheDir}/export" \
+            "${cacheDir}/images" \
+            "${cacheDir}/js" \
+            "${cacheDir}/upload" \
+            "${feedIconsDir}" \
+            "${lockDir}"
         ''
 
         + (optionalString (cfg.database.type == "pgsql") ''
