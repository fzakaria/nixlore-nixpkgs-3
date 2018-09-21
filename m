From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/atd: wait for atd to start
Date: Fri, 21 Sep 2018 07:28:20 +0000
Message-ID: <47102.patch.8ffd65b12e7e@nixpkgs.nixlore.dev>
In-Reply-To: <47102@nixpkgs.nixlore.dev>
References: <47102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47102/commits/8ffd65b12e7eeb74ddec11efd9fc3b49bbd568ea
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failed non-deterministically when an at command was
issued before the atd daemon was running.
---
 nixos/tests/atd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/atd.nix b/nixos/tests/atd.nix
index 9f367d4c1d2a..25db72799241 100644
--- a/nixos/tests/atd.nix
+++ b/nixos/tests/atd.nix
@@ -16,6 +16,7 @@ import ./make-test.nix ({ pkgs, ... }:
   testScript = ''
     startAll;
 
+    $machine->waitForUnit('atd.service'); # wait for atd to start
     $machine->fail("test -f ~root/at-1");
     $machine->fail("test -f ~alice/at-1");
 
