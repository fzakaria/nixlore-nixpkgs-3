From: "Ioannis Koutras" <ioannis.koutras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test/ipv6: Specify port in curl
Date: Fri, 30 Nov 2018 10:10:17 +0000
Message-ID: <51274.patch.47f3ff1ddc40@nixpkgs.nixlore.dev>
In-Reply-To: <51274@nixpkgs.nixlore.dev>
References: <51274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51274/commits/47f3ff1ddc40115977af34bb4fe28ff36ab4fc32
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ipv6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
index 97f348a9beeb..98ebc176a485 100644
--- a/nixos/tests/ipv6.nix
+++ b/nixos/tests/ipv6.nix
@@ -70,8 +70,8 @@ import ./make-test.nix ({ pkgs, ...} : {
           my $serverIp = waitForAddress $server, "eth1", "global";
           $client->succeed("ping -c 1 $clientIp >&2");
           $client->succeed("ping -c 1 $serverIp >&2");
-          $client->succeed("curl --fail -g http://[$serverIp]");
-          $client->fail("curl --fail -g http://[$clientIp]");
+          $client->succeed("curl --fail -g http://[$serverIp]:80");
+          $client->fail("curl --fail -g http://[$clientIp]:80");
       };
 
       # TODO: test reachability of a machine on another network.
