From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferm: fix race condition in integration test
Date: Sun, 04 Sep 2016 12:31:48 +0000
Message-ID: <18288.patch.26dc4ab81800@nixpkgs.nixlore.dev>
In-Reply-To: <18288@nixpkgs.nixlore.dev>
References: <18288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18288/commits/26dc4ab818009bf207f63d3e429e843935f71dee
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl sent the request faster then nginx bound the port in some cases
---
 nixos/tests/ferm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/ferm.nix b/nixos/tests/ferm.nix
index c0271269ca05..8f2a8c01eebc 100644
--- a/nixos/tests/ferm.nix
+++ b/nixos/tests/ferm.nix
@@ -54,6 +54,7 @@ import ./make-test.nix ({ pkgs, ...} : {
       $client->waitForUnit("network.target");
       $server->waitForUnit("ferm.service");
       $server->waitForUnit("nginx.service");
+      $server->waitUntilSucceeds("ss -ntl | grep -q 80");
 
       subtest "port 80 is allowed", sub {
           $client->succeed("curl --fail -g http://192.168.1.1:80/status");
