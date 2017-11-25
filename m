From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] vdr: set defaultText to satisfy build errors on aarch64
Date: Sat, 25 Nov 2017 22:28:36 +0000
Message-ID: <32050.patch.75bceb378fa3@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/75bceb378fa3643595ac4903d055cabd346f5c8f
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/vdr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
index af748b781290..689db86bc42b 100644
--- a/nixos/modules/services/hardware/vdr.nix
+++ b/nixos/modules/services/hardware/vdr.nix
@@ -18,6 +18,7 @@ in {
       package = mkOption {
         type = types.package;
         default = pkgs.vdr;
+        defaultText = "pkgs.vdr";        
         example = literalExample "pkgs.wrapVdr.override { plugins = with pkgs.vdrPlugins; [ hello ]; }";
         description = "Package to use.";
       };
