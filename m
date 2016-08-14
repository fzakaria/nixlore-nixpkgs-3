From: "Svein Ove Aas" <svein.ove@aas.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crashplan: Wait for filesystems to be mounted before starting
Date: Sun, 14 Aug 2016 09:57:37 +0000
Message-ID: <17728.patch.ed83a0ec8b0d@nixpkgs.nixlore.dev>
In-Reply-To: <17728@nixpkgs.nixlore.dev>
References: <17728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17728/commits/ed83a0ec8b0d015d8fb3855bdbc8ae529fa0e041
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/crashplan.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/crashplan.nix b/nixos/modules/services/backup/crashplan.nix
index a69526f968b0..38cf8eb72fb8 100644
--- a/nixos/modules/services/backup/crashplan.nix
+++ b/nixos/modules/services/backup/crashplan.nix
@@ -28,7 +28,7 @@ with lib;
       description = "CrashPlan Backup Engine";
 
       wantedBy = [ "multi-user.target" ];
-      after    = [ "network.target" ];
+      after    = [ "network.target" "local-fs.target" ];
 
       preStart = ''
         ensureDir() {
