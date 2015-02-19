From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update chronos default port
Date: Thu, 19 Feb 2015 10:40:24 +0000
Message-ID: <6452.patch.a661802d29c7@nixpkgs.nixlore.dev>
In-Reply-To: <6452@nixpkgs.nixlore.dev>
References: <6452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6452/commits/a661802d29c7326d7407160eed65899726806036
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update chronos default port to match the one documented on
their website (http://airbnb.github.io/chronos). The one in
their repo (the current one) clashes with the marathon documented
one.
---
 nixos/modules/services/scheduling/chronos.nix            | 2 +-
 pkgs/applications/networking/cluster/chronos/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/scheduling/chronos.nix b/nixos/modules/services/scheduling/chronos.nix
index 277cdd632809..f36b886a744b 100644
--- a/nixos/modules/services/scheduling/chronos.nix
+++ b/nixos/modules/services/scheduling/chronos.nix
@@ -18,7 +18,7 @@ in {
 
     httpPort = mkOption {
       description = "Chronos listening port";
-      default = 8080;
+      default = 4400;
       type = types.int;
     };
 
diff --git a/pkgs/applications/networking/cluster/chronos/default.nix b/pkgs/applications/networking/cluster/chronos/default.nix
index 58d56feea709..14f5d251240e 100644
--- a/pkgs/applications/networking/cluster/chronos/default.nix
+++ b/pkgs/applications/networking/cluster/chronos/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage    = https://github.com/airbnb/chronos;
+    homepage    = http://airbnb.github.io/chronos;
     license     = licenses.asl20;
     description = "Fault tolerant job scheduler for Mesos which handles dependencies and ISO8601 based schedules";
     maintainers = with maintainers; [ offline ];
