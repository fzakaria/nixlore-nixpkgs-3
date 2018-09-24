From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: doc: nixos-manual: fix assert
Date: Mon, 24 Sep 2018 21:19:43 +0000
Message-ID: <47298.patch.3c0cced27208@nixpkgs.nixlore.dev>
In-Reply-To: <47298@nixpkgs.nixlore.dev>
References: <47298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47298/commits/3c0cced27208b2d80dc0a4b1e2637bf85d912388
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nixos-manual.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nixos-manual.nix b/nixos/modules/services/misc/nixos-manual.nix
index 023a933fd893..7202269d3421 100644
--- a/nixos/modules/services/misc/nixos-manual.nix
+++ b/nixos/modules/services/misc/nixos-manual.nix
@@ -6,7 +6,10 @@
 
 with lib;
 
-let cfg = config.services.nixosManual; in
+let
+  cfg = config.services.nixosManual;
+  cfgd = config.documentation;
+in
 
 {
 
@@ -44,7 +47,7 @@ let cfg = config.services.nixosManual; in
   config = mkIf cfg.showManual {
 
     assertions = [{
-      assertion = config.documentation.nixos.enable;
+      assertion = cfgd.enable && cfgd.nixos.enable;
       message   = "Can't enable `service.nixosManual.showManual` without `documentation.nixos.enable`";
     }];
 
