From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/initrd-network-ssh: fix test
Date: Wed, 04 Mar 2020 17:49:57 +0000
Message-ID: <81744.patch.fffd09d21ced@nixpkgs.nixlore.dev>
In-Reply-To: <81744@nixpkgs.nixlore.dev>
References: <81744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81744/commits/fffd09d21ced2b33d261a9d26b6cf950b35f06dc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as it takes a moment until the initrd-network is loaded. Please
note that this is currently only reproducible on release-20.03.
---
 nixos/tests/initrd-network-ssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
index 73d9f938e226..cb1c0e2a59a9 100644
--- a/nixos/tests/initrd-network-ssh/default.nix
+++ b/nixos/tests/initrd-network-ssh/default.nix
@@ -57,7 +57,7 @@ import ../make-test-python.nix ({ lib, ... }:
     start_all()
     client.wait_for_unit("network.target")
     client.wait_until_succeeds("ping -c 1 server")
-    client.succeed(
+    client.wait_until_succeeds(
         "ssh -i /etc/sshKey -o UserKnownHostsFile=/etc/knownHosts server 'touch /fnord'"
     )
     client.shutdown()
