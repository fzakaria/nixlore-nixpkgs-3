From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/openthread-border-router: fix sysctls for interface names with dots
Date: Fri, 25 Dec 2026 22:50:01 +0000
Message-ID: <607426.patch.b0ae86f78841@nixpkgs.nixlore.dev>
In-Reply-To: <607426@nixpkgs.nixlore.dev>
References: <607426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607426/commits/b0ae86f78841d821d8b9ede8bcd66bfc3c77ad91
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-sysctl converts the dots in a key to slashes to get the path
under /proc/sys. For a backbone interface such as the VLAN eth0.100,
this also converted the dot in the interface name, so accept_ra and
accept_ra_rt_info_max_plen were never applied:

  Couldn't write '2' to 'net/ipv6/conf/eth0/100/accept_ra', ignoring: No such file or directory

Write that dot as a slash, which systemd-sysctl converts back to a dot.
---
 .../services/home-automation/openthread-border-router.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 9e2fec915ae0..5c1a623b83e9 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -190,11 +190,11 @@ in
     // lib.listToAttrs (
       lib.concatMap (iface: [
         {
-          name = "net.ipv6.conf.${iface}.accept_ra";
+          name = "net.ipv6.conf.${lib.replaceString "." "/" iface}.accept_ra";
           value = 2;
         }
         {
-          name = "net.ipv6.conf.${iface}.accept_ra_rt_info_max_plen";
+          name = "net.ipv6.conf.${lib.replaceString "." "/" iface}.accept_ra_rt_info_max_plen";
           value = 64;
         }
       ]) cfg.backboneInterfaces
