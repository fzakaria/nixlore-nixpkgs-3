From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/network-interfaces: Fix bug in converting old ipAddresses
Date: Sun, 31 Aug 2014 19:30:12 +0000
Message-ID: <3908.patch.02ecc98e87dd@nixpkgs.nixlore.dev>
In-Reply-To: <3908@nixpkgs.nixlore.dev>
References: <3908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3908/commits/02ecc98e87dd35afe5a07299a9d0674ed1533ace
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index ac3a55332e4e..2adb4bcfabab 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -586,10 +586,10 @@ in
           let
             ips = i.ip4 ++ optionals cfg.enableIPv6 i.ip6
               ++ optional (i.ipAddress != null) {
-                ipAddress = i.ipAddress;
+                address = i.ipAddress;
                 prefixLength = i.prefixLength;
               } ++ optional (cfg.enableIPv6 && i.ipv6Address != null) {
-                ipAddress = i.ipv6Address;
+                address = i.ipv6Address;
                 prefixLength = i.ipv6PrefixLength;
               };
           in
