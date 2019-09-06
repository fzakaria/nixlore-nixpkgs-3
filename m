From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] elk-5: Remove tests
Date: Fri, 06 Sep 2019 13:23:40 +0000
Message-ID: <68207.patch.0cce8856b200@nixpkgs.nixlore.dev>
In-Reply-To: <68207@nixpkgs.nixlore.dev>
References: <68207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68207/commits/0cce8856b2009d919f9372bcd2fce3019ff525d3
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are EOL and are about to be removed
---
 nixos/tests/elk.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index 95371ef44436..7837fbd28335 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -178,12 +178,6 @@ let
     '';
   };
 in mapAttrs mkElkTest {
-  "ELK-5" = {
-    elasticsearch = pkgs.elasticsearch5;
-    logstash      = pkgs.logstash5;
-    kibana        = pkgs.kibana5;
-    journalbeat   = pkgs.journalbeat5;
-  };
   "ELK-6" =
     if enableUnfree
     then {
