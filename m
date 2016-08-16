From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] ferm: fix race condition in integration test
Date: Tue, 16 Aug 2016 22:19:56 +0000
Message-ID: <17783.patch.f95cf2d8c3ea@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/f95cf2d8c3ea5e32d333fdc656e9414c2caa49ac
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl sent the request faster then nginx bound the port in some cases

(cherry picked from commit 26dc4ab818009bf207f63d3e429e843935f71dee)
Signed-off-by: Domen Kožar <domen@dev.si>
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
