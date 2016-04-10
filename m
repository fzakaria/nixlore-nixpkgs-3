From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nixpkgs-metrics: Suppress build products
Date: Sun, 10 Apr 2016 18:45:09 +0000
Message-ID: <14575.patch.5d391c49a9ec@nixpkgs.nixlore.dev>
In-Reply-To: <14575@nixpkgs.nixlore.dev>
References: <14575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14575/commits/5d391c49a9eceb178abb5e5f49722a63772a6a5b
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03df731fb5cb318592382e33928504a52e894746)
---
 pkgs/top-level/metrics.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 44cf87f1094e..2a54566ef4a7 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -12,6 +12,7 @@ runCommand "nixpkgs-metrics"
     nix-store --init
 
     mkdir -p $out/nix-support
+    touch $out/nix-support/hydra-build-products
 
     run() {
       local name="$1"
