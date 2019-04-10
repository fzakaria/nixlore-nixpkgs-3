From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] prometheus: rename the generic function to buildPrometheus
Date: Wed, 10 Apr 2019 12:16:24 +0000
Message-ID: <59262.patch.e67d8b0473c9@nixpkgs.nixlore.dev>
In-Reply-To: <59262@nixpkgs.nixlore.dev>
References: <59262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59262/commits/e67d8b0473c9df7249fe8cec3af1352bc09b04f3
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `generic` function is now exported it should have a less
generic name, pun intended.

(cherry picked from commit b6fdd1a0fcd2cadb0c84e793d00c798d62168f05)
---
 pkgs/servers/monitoring/prometheus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index b2e6ffc59963..b9acb142cfff 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -3,7 +3,7 @@
 let
   goPackagePath = "github.com/prometheus/prometheus";
 in rec {
-  generic = { version, sha256, doCheck ? true, ... }@attrs:
+  buildPrometheus = { version, sha256, doCheck ? true, ... }@attrs:
     let attrs' = builtins.removeAttrs attrs ["version" "sha256"]; in
       buildGoPackage ({
         name = "prometheus-${version}";
@@ -42,12 +42,12 @@ in rec {
         };
     } // attrs');
 
-  prometheus_1 = generic {
+  prometheus_1 = buildPrometheus {
     version = "1.8.2";
     sha256 = "088flpg3qgnj9afl9vbaa19v2s1d21yxy38nrlv5m7cxwy2pi5pv";
   };
 
-  prometheus_2 = generic {
+  prometheus_2 = buildPrometheus {
     version = "2.6.0";
     sha256 = "1d9zwzs280pw9zspqwp7xx3ji04lfg2v9l5qhrfy3y633ghcmpxz";
   };
