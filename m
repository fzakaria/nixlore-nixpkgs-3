From: "DeltaCalcium" <git@deltacalcium.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flaresolverr: Add assertion for fontconfig
Date: Thu, 24 Dec 2026 16:25:13 +0000
Message-ID: <606969.patch.b554374ddcea@nixpkgs.nixlore.dev>
In-Reply-To: <606969@nixpkgs.nixlore.dev>
References: <606969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606969/commits/b554374ddceac670bc04ddb29189cc5e16f41107
X-GitHub-Login: DeltaCalcium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/flaresolverr.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/flaresolverr.nix b/nixos/modules/services/misc/flaresolverr.nix
index 8aad08abd781..2f77024529f2 100644
--- a/nixos/modules/services/misc/flaresolverr.nix
+++ b/nixos/modules/services/misc/flaresolverr.nix
@@ -30,6 +30,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.fonts.fontconfig.enable;
+        message = "FlareSolverr requires fonts.fontconfig.enable to be true.";
+      }
+    ];
+
     systemd.services.flaresolverr = {
       description = "FlareSolverr";
       after = [ "network.target" ];
