From: =?utf-8?b?0JTQsNC90LjQu9C+INCT0LvQuNC90YHRjNC60LjQuSAoRGFueWxvIEhseW5z?= =?utf-8?b?a3lpKQ==?= <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Sun, 29 May 2016 21:02:44 +0000
Message-ID: <15815.patch.a875bfbca493@nixpkgs.nixlore.dev>
In-Reply-To: <15815@nixpkgs.nixlore.dev>
References: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815/commits/a875bfbca493d51636398ed19a53f881ef3b0ad4
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without "default.target" your NAT settings won't be applied on normal `nixos-rebuild switch`, you have to manually restart nat service.
---
 nixos/modules/services/networking/nat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
index 9d163e60d5ea..376385202930 100644
--- a/nixos/modules/services/networking/nat.nix
+++ b/nixos/modules/services/networking/nat.nix
@@ -170,7 +170,7 @@ in
 
     systemd.services = mkIf (!config.networking.firewall.enable) { nat = {
       description = "Network Address Translation";
-      wantedBy = [ "network.target" ];
+      wantedBy = [ "network.target" "default.target" ];
       after = [ "network-interfaces.target" "systemd-modules-load.service" ];
       path = [ pkgs.iptables ];
       unitConfig.ConditionCapability = "CAP_NET_ADMIN";
