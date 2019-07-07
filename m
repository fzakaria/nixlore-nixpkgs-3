From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lidarr: re-add home attribute
Date: Sun, 07 Jul 2019 11:43:14 +0000
Message-ID: <64412.patch.e2247dceb3c5@nixpkgs.nixlore.dev>
In-Reply-To: <64412@nixpkgs.nixlore.dev>
References: <64412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64412/commits/e2247dceb3c5ca896d2eda49eb91c548c1c3e91b
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was accidentally removed in a previous PR and broke things.
---
 nixos/modules/services/misc/lidarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/lidarr.nix b/nixos/modules/services/misc/lidarr.nix
index 4c37bd74f150..40755c162171 100644
--- a/nixos/modules/services/misc/lidarr.nix
+++ b/nixos/modules/services/misc/lidarr.nix
@@ -68,6 +68,7 @@ in
     users.users = mkIf (cfg.user == "lidarr") {
       lidarr = {
         group = cfg.group;
+        home = "/var/lib/lidarr";
         uid = config.ids.uids.lidarr;
       };
     };
