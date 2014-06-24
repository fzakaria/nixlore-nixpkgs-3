From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/dhcpd: Wait until network interfaces are configured to start
Date: Tue, 24 Jun 2014 22:58:54 +0000
Message-ID: <3074.patch.d0c0c2f9ba34@nixpkgs.nixlore.dev>
In-Reply-To: <3074@nixpkgs.nixlore.dev>
References: <3074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3074/commits/d0c0c2f9ba34c7bc2a03b4468cc9535d99a1db1c
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/dhcpd.nix b/nixos/modules/services/networking/dhcpd.nix
index e1c404265f4d..900df67b53aa 100644
--- a/nixos/modules/services/networking/dhcpd.nix
+++ b/nixos/modules/services/networking/dhcpd.nix
@@ -120,6 +120,8 @@ in
 
         wantedBy = [ "multi-user.target" ];
 
+        after = [ "network.target" ];
+
         path = [ pkgs.dhcp ];
 
         preStart =
