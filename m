From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix service.kresd fails due to kresd-cachedir hiatus
Date: Sun, 25 Feb 2018 00:38:41 +0000
Message-ID: <35508.patch.1b61db6aa574@nixpkgs.nixlore.dev>
In-Reply-To: <35508@nixpkgs.nixlore.dev>
References: <35508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35508/commits/1b61db6aa574336e732951c7c5b7d3a5c7dda78b
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index b0b3a8480d1f..82b633fc01ea 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -89,6 +89,7 @@ in
     # Create the cacheDir; tmpfiles don't work on nixos-rebuild switch.
     systemd.services.kresd-cachedir = {
       serviceConfig.Type = "oneshot";
+      serviceConfig.RemainAfterExit = "yes";
       script = ''
         if [ ! -d '${cfg.cacheDir}' ]; then
           mkdir -p '${cfg.cacheDir}'
