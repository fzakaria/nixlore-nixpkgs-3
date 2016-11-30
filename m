From: "lbonn" <bonnans.l@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: remove dependency on ip-up.target
Date: Wed, 30 Nov 2016 23:26:03 +0000
Message-ID: <20825.patch.288e75c5f9c4@nixpkgs.nixlore.dev>
In-Reply-To: <20825@nixpkgs.nixlore.dev>
References: <20825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20825/commits/288e75c5f9c45062f7401f40d11b0c04199eca4c
X-GitHub-Login: lbonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was deprecated and removed from all modules in the tree by #18319.

The wireguard module PR (#17933) was still in the review at the time and
the deprecated usage managed to slip inside.
---
 nixos/modules/services/networking/wireguard.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 35918e42b402..52dd5502147e 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -151,7 +151,8 @@ let
     nameValuePair "wireguard-${name}"
       {
         description = "WireGuard Tunnel - ${name}";
-        wantedBy = [ "ip-up.target" ];
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
