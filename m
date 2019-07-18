From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/7]_tests/printing:_don=E2=80=99t_wait_for_unit_service?= =?utf-8?q?s?=
Date: Thu, 18 Jul 2019 21:53:18 +0000
Message-ID: <65040.patch.01cd4663d67b@nixpkgs.nixlore.dev>
In-Reply-To: <65040@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040/commits/01cd4663d67b061e9ad580e0e2c689d093b8ae10
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are now socket activated, we don’t need it to start up front.
---
 nixos/tests/printing.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index e8702c1ffbf1..72ee641948f1 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -34,10 +34,6 @@ import ./make-test.nix ({pkgs, ... }: {
     ''
       startAll;
 
-      # Make sure that cups is up on both sides.
-      $server->waitForUnit("cups.service");
-      $client->waitForUnit("cups.service");
-      $client->sleep(10); # wait until cups is fully initialized
       $client->succeed("lpstat -r") =~ /scheduler is running/ or die;
       # check local encrypted connections work without error
       $client->succeed("lpstat -E -r") =~ /scheduler is running/ or die;
