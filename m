From: "Martin Bornhold" <mb@bo-tech.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-container: Modify existing test to cover show-ip command
Date: Thu, 16 Nov 2017 19:36:54 +0000
Message-ID: <31753.patch.25b71e18f50e@nixpkgs.nixlore.dev>
In-Reply-To: <31753@nixpkgs.nixlore.dev>
References: <31753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31753/commits/25b71e18f50ed951ada5ad63e32f25d990abec5e
X-GitHub-Login: mbld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified the existing test to check that the 'nixos-container show-ip' command
can handle ipv4 addresses with submask in CIDR notation.
---
 nixos/tests/containers-bridge.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/containers-bridge.nix b/nixos/tests/containers-bridge.nix
index 598abd22e61b..b8d4759684cc 100644
--- a/nixos/tests/containers-bridge.nix
+++ b/nixos/tests/containers-bridge.nix
@@ -69,6 +69,12 @@ import ./make-test.nix ({ pkgs, ...} : {
       $machine->succeed("ping -n -c 1 $ip6");
       $machine->succeed("curl --fail http://[$ip6]/ > /dev/null");
 
+      # Check that nixos-container show-ip works in case of an ipv4 address with
+      # subnetmask in CIDR notation.
+      my $result = $machine->succeed("nixos-container show-ip webserver");
+      chomp $result;
+      $result eq $ip or die;
+
       # Stop the container.
       $machine->succeed("nixos-container stop webserver");
       $machine->fail("curl --fail --connect-timeout 2 http://$ip/ > /dev/null");
