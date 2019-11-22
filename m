From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxd: also use default text for other package options
Date: Fri, 22 Nov 2019 07:37:52 +0000
Message-ID: <73902.patch.ccb3846596fa@nixpkgs.nixlore.dev>
In-Reply-To: <73902@nixpkgs.nixlore.dev>
References: <73902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73902/commits/ccb3846596fa72db62b68f09c3e5864ec3a68796
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
index 0e22fb544ad5..de48d3a780e2 100644
--- a/nixos/modules/virtualisation/lxd.nix
+++ b/nixos/modules/virtualisation/lxd.nix
@@ -31,6 +31,7 @@ in
       package = mkOption {
         type = types.package;
         default = pkgs.lxd;
+        defaultText = "pkgs.lxd";
         description = ''
           The LXD package to use.
         '';
@@ -39,6 +40,7 @@ in
       lxcPackage = mkOption {
         type = types.package;
         default = pkgs.lxc;
+        defaultText = "pkgs.lxc";
         description = ''
           The LXC package to use with LXD (required for AppArmor profiles).
         '';
