From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/i3wm: prevent non-deterministic failure
Date: Wed, 29 Aug 2018 17:12:08 +0000
Message-ID: <45759.patch.28fc4ac542e9@nixpkgs.nixlore.dev>
In-Reply-To: <45759@nixpkgs.nixlore.dev>
References: <45759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45759/commits/28fc4ac542e9d628a7a566ca1c23b31c33cca502
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failed sporadically on Hydra, probably due to timing issues.
These changes should make that less likely to occur.
---
 nixos/tests/i3wm.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/i3wm.nix b/nixos/tests/i3wm.nix
index 245c17eedf7e..e51aee30fdb0 100644
--- a/nixos/tests/i3wm.nix
+++ b/nixos/tests/i3wm.nix
@@ -16,18 +16,20 @@ import ./make-test.nix ({ pkgs, ...} : {
     $machine->waitForFile("/home/alice/.Xauthority");
     $machine->succeed("xauth merge ~alice/.Xauthority");
     $machine->waitForWindow(qr/first configuration/);
-    $machine->sleep(1);
+    $machine->sleep(2);
     $machine->screenshot("started");
     $machine->sendKeys("ret");
-    $machine->sleep(1);
+    $machine->sleep(2);
     $machine->sendKeys("alt");
-    $machine->sleep(1);
+    $machine->sleep(2);
     $machine->screenshot("configured");
     $machine->sendKeys("ret");
+    # make sure the config file is created before we continue
+    $machine->waitForFile("/home/alice/.config/i3/config");
     $machine->sleep(2);
     $machine->sendKeys("alt-ret");
     $machine->waitForWindow(qr/machine.*alice/);
-    $machine->sleep(1);
+    $machine->sleep(2);
     $machine->screenshot("terminal");
   '';
 })
