From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/slurm: fix test
Date: Mon, 03 Jun 2019 04:15:32 +0000
Message-ID: <62570.patch.fcde30593247@nixpkgs.nixlore.dev>
In-Reply-To: <62570@nixpkgs.nixlore.dev>
References: <62570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62570/commits/fcde30593247765ba9bd063320e5d073ae4b5441
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry slurmdbd seems to be delayed.
Increasing the waiting time make the test more reliable.
---
 nixos/tests/slurm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index 720c36d472e1..4c2cd3c3d264 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -135,8 +135,8 @@ in {
 
   subtest "check_slurm_dbd", sub {
     # find the srun job from above in the database
-    sleep 2;
-    $submit->succeed("sacct | grep hostname");
+    sleep 5;
+    $control->succeed("sacct | grep hostname");
   };
   '';
 })
