From: "Kai Harries" <kai.harries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sysState: define option type, fix spelling
Date: Sun, 23 Oct 2016 17:06:37 +0000
Message-ID: <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
In-Reply-To: <19809@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809/commits/0f8489e4b841a51dc17b38211eff7d97a3deff3a
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/vnstat.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
index 6941216aec8b..f6be7c7fd34a 100644
--- a/nixos/modules/services/monitoring/vnstat.nix
+++ b/nixos/modules/services/monitoring/vnstat.nix
@@ -7,9 +7,10 @@ let
 in {
   options.services.vnstat = {
     enable = mkOption {
+      type = types.bool;
       default = false;
       description = ''
-        Wether to enable update of network usage statistics via vnstatd.
+        Whether to enable update of network usage statistics via vnstatd.
       '';
     };
   };
