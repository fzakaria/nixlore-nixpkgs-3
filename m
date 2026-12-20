From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: add third-party packaging links
Date: Sun, 20 Dec 2026 02:26:27 +0000
Message-ID: <604909.patch.cf4eeb7e1559@nixpkgs.nixlore.dev>
In-Reply-To: <604909@nixpkgs.nixlore.dev>
References: <604909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604909/commits/cf4eeb7e15595c377abef51c9ce1473b545cae07
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 67d0be54b965..898cb174aa52 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -426,6 +426,9 @@ in
       postgresEnv
       // redisEnv
       // {
+        IMMICH_THIRD_PARTY_SOURCE_URL = "https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/im/immich/package.nix";
+        IMMICH_THIRD_PARTY_BUG_FEATURE_URL = "https://github.com/NixOS/nixpkgs/issues?q=immich";
+        IMMICH_THIRD_PARTY_DOCUMENTATION_URL = "https://wiki.nixos.org/wiki/Immich";
         IMMICH_HOST = cfg.host;
         IMMICH_PORT = toString cfg.port;
         IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
