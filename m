From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nat: substitute iptables for compat under nftables
Date: Fri, 10 Apr 2020 23:07:28 +0000
Message-ID: <84949.patch.885a57bcf727@nixpkgs.nixlore.dev>
In-Reply-To: <84949@nixpkgs.nixlore.dev>
References: <84949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84949/commits/885a57bcf7278d5da3e3c55a3ffdbad0774c0850
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nat.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 21ae9eb8b6d4..1919bd312c35 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -254,7 +254,11 @@ in
         }
       ];
 
-      environment.systemPackages = [ pkgs.iptables ];
+      environment.systemPackages = let
+        iptables = if config.networking.nftables.enable
+                   then pkgs.iptables-nftables-compat
+                   else pkgs.iptables;
+      in [ iptables ];
 
       boot = {
         kernelModules = [ "nf_nat_ftp" ];
