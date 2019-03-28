From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailcatcher: fix test to be compatible with mailcatcher 7.x series
Date: Thu, 28 Mar 2019 15:19:22 +0000
Message-ID: <58489.patch.417da42c0220@nixpkgs.nixlore.dev>
In-Reply-To: <58489@nixpkgs.nixlore.dev>
References: <58489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58489/commits/417da42c0220632facea657feacc8cca1d830496
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mailcatcher.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/mailcatcher.nix b/nixos/tests/mailcatcher.nix
index 1bed13b23f66..d45b5d4edfc5 100644
--- a/nixos/tests/mailcatcher.nix
+++ b/nixos/tests/mailcatcher.nix
@@ -21,6 +21,6 @@ import ./make-test.nix ({ lib, ... }:
     $machine->waitForUnit('mailcatcher.service');
     $machine->waitForOpenPort('1025');
     $machine->succeed('echo "this is the body of the email" | mail -s "subject" root@example.org');
-    $machine->succeed('curl http://localhost:1080/messages/1.json') =~ /this is the body of the email/ or die;
+    $machine->succeed('curl http://localhost:1080/messages/1.source') =~ /this is the body of the email/ or die;
   '';
 })
