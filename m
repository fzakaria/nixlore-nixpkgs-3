From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests/slurm: wait for open DBD port
Date: Tue, 20 Nov 2018 23:18:48 +0000
Message-ID: <50862.patch.8eee1ec2a9f0@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862/commits/8eee1ec2a9f0925bcf9589b330faacd0255ae700
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes tests more reliable. It seems
that waitForUnit(slurmdbd.service) is not sufficient
on some systems.
---
 nixos/tests/slurm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index 30e408c7db1e..b4458d8d0954 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -101,6 +101,7 @@ in {
   subtest "can_start_slurmdbd", sub {
     $dbd->succeed("systemctl restart slurmdbd");
     $dbd->waitForUnit("slurmdbd.service");
+    $dbd->waitForOpenPort(6819);
   };
 
   # there needs to be an entry for the current
