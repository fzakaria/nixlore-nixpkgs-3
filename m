From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP
Date: Mon, 24 Dec 2018 23:36:53 +0000
Message-ID: <52799.patch.424e693e31e0@nixpkgs.nixlore.dev>
In-Reply-To: <52799@nixpkgs.nixlore.dev>
References: <52799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52799/commits/424e693e31e0e078697816887624fb8ffc2deb98
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/graphite.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index 384c2be7b99e..9ccd3824864a 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -60,7 +60,7 @@ let
   carbonEnv = {
     PYTHONPATH = let
       cenv = pkgs.python.buildEnv.override {
-        extraLibs = [ pkgs.pythonPackages.carbon ];
+        extraLibs = [ pkgs.python27Packages.carbon ];
       };
       cenvPack =  "${cenv}/${pkgs.python.sitePackages}";
     # opt/graphite/lib contains twisted.plugins.carbon-cache
@@ -130,7 +130,7 @@ in {
       finders = mkOption {
         description = "List of finder plugins to load.";
         default = [];
-        example = literalExample "[ pkgs.python3Packages.influxgraph ]";
+        example = literalExample "[ pkgs.python27Packages.influxgraph ]";
         type = types.listOf types.package;
       };
 
