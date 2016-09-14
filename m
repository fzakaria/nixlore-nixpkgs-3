From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Let the Avahi test wait until avahi is really up.
Date: Wed, 14 Sep 2016 20:24:10 +0000
Message-ID: <18604.patch.89cfb73551e5@nixpkgs.nixlore.dev>
In-Reply-To: <18604@nixpkgs.nixlore.dev>
References: <18604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18604/commits/89cfb73551e534b6a405dd80fdc639410b0fb103
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network.target does not imply that avahi is up.
---
 nixos/tests/avahi.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index 976a770e887c..574e149c5cfc 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -28,6 +28,8 @@ import ./make-test.nix ({ pkgs, ... } : {
        # mDNS.
        $one->waitForUnit("network.target");
        $two->waitForUnit("network.target");
+       $one->waitForUnit("avahi-daemon.service");
+       $two->waitForUnit("avahi-daemon.service");
 
        $one->succeed("avahi-resolve-host-name one.local | tee out >&2");
        $one->succeed("test \"`cut -f1 < out`\" = one.local");
