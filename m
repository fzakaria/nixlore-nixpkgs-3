From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] neutron: set default value to extraPackages
Date: Thu, 13 Oct 2016 20:29:39 +0000
Message-ID: <19529.patch.d7034b642ea2@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/d7034b642ea232170c6d2e6975c693b5786bac49
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/neutron.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 1d671fd54590..f2379af14124 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -137,6 +137,7 @@ in {
     extraPackages = mkOption {
       type = types.listOf types.package;
       example = literalExample "pkgs.snabb-neutron";
+      default = [ ];
       description = ''
         List of extra Python packages to be installed in all
         Neutron services. Useful for adding additional Neutron drivers.
