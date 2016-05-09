From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] nixpkgs-metrics: Suppress build products
Date: Mon, 09 May 2016 09:36:59 +0000
Message-ID: <15317.patch.f8a795e882b0@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/f8a795e882b0bed896898d37e2393c2c10752113
X-GitHub-Login: zagy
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
