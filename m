From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/snips-sh: don't delete the data directory on boot
Date: Fri, 01 Jan 2027 13:35:02 +0000
Message-ID: <610154.patch.4772a259e511@nixpkgs.nixlore.dev>
In-Reply-To: <610154@nixpkgs.nixlore.dev>
References: <610154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610154/commits/4772a259e5114972a1d834bb2a17068afd56c435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `D` tmpfiles type also empties the directory at every boot, which
deletes the snips.sh database and SSH host keys. `d` only creates the
directory if it is missing.

(cherry picked from commit 54d18a508ff1c6c1b6efc3d4ebb793c73d2ef3f7)
---
 nixos/modules/services/web-apps/snips-sh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/snips-sh.nix b/nixos/modules/services/web-apps/snips-sh.nix
index fa3b09870656..c47c7b6cac5a 100644
--- a/nixos/modules/services/web-apps/snips-sh.nix
+++ b/nixos/modules/services/web-apps/snips-sh.nix
@@ -101,7 +101,7 @@ in
   config = mkIf cfg.enable {
     systemd = {
       tmpfiles.settings."10-snips-sh" = {
-        "${cfg.stateDir}/data".D = {
+        "${cfg.stateDir}/data".d = {
           mode = "0755";
         };
       };
