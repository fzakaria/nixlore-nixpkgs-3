From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipfs: Set IPFS_PATH globally when daemon is enabled
Date: Thu, 19 Jan 2017 18:20:34 +0000
Message-ID: <21992.patch.3e74d2c179d8@nixpkgs.nixlore.dev>
In-Reply-To: <21992@nixpkgs.nixlore.dev>
References: <21992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21992/commits/3e74d2c179d81dafd890285bf8faed6aff338fa8
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index 104b5b92620e..c54bed0c8a27 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -79,6 +79,7 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.ipfs ];
+    environment.variables.IPFS_PATH = cfg.dataDir + "/.ipfs";
 
     users.extraUsers = mkIf (cfg.user == "ipfs") {
       ipfs = {
