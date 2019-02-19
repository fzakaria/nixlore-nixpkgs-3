From: "Jean-Philippe Braun" <eon@patapon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus_2: 2.6.0 -> 2.7.1
Date: Tue, 19 Feb 2019 08:25:28 +0000
Message-ID: <56037.patch.67e0411a1262@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037/commits/67e0411a1262b6a8c6daaf7318d38b327bfdeed0
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index 03080376ec2a..6a86ed952612 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -7,6 +7,7 @@ let
     let attrs' = builtins.removeAttrs attrs ["version" "sha256"]; in
       buildGoPackage ({
         name = "prometheus-${version}";
+        inherit version;
 
         inherit goPackagePath;
 
@@ -50,7 +51,7 @@ in rec {
   };
 
   prometheus_2 = generic {
-    version = "2.6.0";
-    sha256 = "1d9zwzs280pw9zspqwp7xx3ji04lfg2v9l5qhrfy3y633ghcmpxz";
+    version = "2.7.1";
+    sha256 = "09dk2a9r34nw8qcfd25cyklx0q3gd1viib4dlir52sdvj2rc1ng7";
   };
 }
