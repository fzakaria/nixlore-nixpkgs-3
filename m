From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] tests: xmonad less dependent on timings
Date: Sun, 15 Oct 2017 20:33:10 +0000
Message-ID: <30448.patch.e3fa7ef391db@nixpkgs.nixlore.dev>
In-Reply-To: <30448@nixpkgs.nixlore.dev>
References: <30448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30448/commits/e3fa7ef391db378f24fd34def7d1de6598de123a
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84e34d4d5d9ebcfe76119192939eeff6fc858bc2)
---
 nixos/tests/xmonad.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/xmonad.nix b/nixos/tests/xmonad.nix
index 2e86f942a662..3ea455c393c4 100644
--- a/nixos/tests/xmonad.nix
+++ b/nixos/tests/xmonad.nix
@@ -19,6 +19,7 @@ import ./make-test.nix ({ pkgs, ...} : {
     $machine->waitForX;
     $machine->waitForFile("/home/alice/.Xauthority");
     $machine->succeed("xauth merge ~alice/.Xauthority");
+    $machine->waitUntilSucceeds("xmonad --restart");
     $machine->sleep(3);
     $machine->sendKeys("alt-shift-ret");
     $machine->waitForWindow(qr/machine.*alice/);
