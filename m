From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metrics.nix: add nix-env.qaCountDrv metric
Date: Fri, 22 Feb 2019 17:00:11 +0000
Message-ID: <56201.patch.36aa5b691d50@nixpkgs.nixlore.dev>
In-Reply-To: <56201@nixpkgs.nixlore.dev>
References: <56201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56201/commits/36aa5b691d50f156244647415596327f7646e2dc
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before ae16dd1a15dfbe29c6a1de61c4cc23e2cd6487f0 `nix-env.qaCount` and
`nix-env.qaCountDrv` were equivalent, after that change that is no longer
the case so this needs a separate metric now.
---
 pkgs/top-level/metrics.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index c4253973cbbc..d9cf985e41f9 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -55,6 +55,9 @@ runCommand "nixpkgs-metrics"
     num=$(nix-env -f ${nixpkgs} -qa | wc -l)
     echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
 
+    num=$(nix-env -f ${nixpkgs} -qa --drv-path | wc -l)
+    echo "nix-env.qaCountDrv $num" >> $out/nix-support/hydra-metrics
+
     # TODO: this has been ignored for some time
     # GC Warning: Bad initial heap size 128k - ignoring it.
     #export GC_INITIAL_HEAP_SIZE=128k
