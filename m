From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/borgbackup: change path type to string
Date: Thu, 10 Jan 2019 14:08:17 +0000
Message-ID: <53756.patch.76e0c5176d74@nixpkgs.nixlore.dev>
In-Reply-To: <53756@nixpkgs.nixlore.dev>
References: <53756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53756/commits/76e0c5176d7496302fe0743006c18d1ba99cb1e1
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: yorickvP <yorickvanpelt@gmail.com>
---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 042eab0ddbee..2ad116a7872a 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -191,7 +191,7 @@ in {
         options = {
 
           paths = mkOption {
-            type = with types; coercedTo path lib.singleton (listOf str);
+            type = with types; coercedTo str lib.singleton (listOf str);
             description = "Path(s) to back up.";
             example = "/home/user";
           };
