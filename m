From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup!
Date: Wed, 11 Feb 2015 12:25:37 +0000
Message-ID: <6302.patch.e3633d485c3e@nixpkgs.nixlore.dev>
In-Reply-To: <6302@nixpkgs.nixlore.dev>
References: <6302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6302/commits/e3633d485c3e9f10588b0ea8931414c731ec03f8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/rsnapshot.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/nixos/modules/services/backup/rsnapshot.nix b/nixos/modules/services/backup/rsnapshot.nix
index a8504d752b8d..3b09151b2251 100644
--- a/nixos/modules/services/backup/rsnapshot.nix
+++ b/nixos/modules/services/backup/rsnapshot.nix
@@ -70,18 +70,7 @@ in
       environment.systemPackages = [ myRsnapshot ];
 
       systemd.services.rsnapshot.preStart = ''
-        ensureDir() {
-          dir=$1
-          mode=$2
-
-          if ! test -e $dir; then
-            ${pkgs.coreutils}/bin/mkdir -m $mode -p $dir
-          elif [ "$(${pkgs.coreutils}/bin/stat -c %a $dir)" != "$mode" ]; then
-            ${pkgs.coreutils}/bin/chmod $mode $dir
-          fi
-        }
-
-        ensureDir ${rundir} 755
+        mkdir -p --mode=755 ${rundir}
       '';
 
       services.cron.systemCronJobs =
