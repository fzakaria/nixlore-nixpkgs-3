From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test/systemd: fix broken test
Date: Sun, 15 Apr 2018 23:00:39 +0000
Message-ID: <38979.patch.9d5af5871d70@nixpkgs.nixlore.dev>
In-Reply-To: <38979@nixpkgs.nixlore.dev>
References: <38979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38979/commits/9d5af5871d7099185d35c836934fc5b551a0080a
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

timing bug resulted in sporadic test failures on hydra
---
 nixos/tests/systemd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index 2df6f341c4ef..65aa553b3148 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -46,6 +46,8 @@ import ./make-test.nix {
 
   testScript = ''
     $machine->waitForX;
+    # wait for user services
+    $machine->waitForUnit("default.target","alice");
 
     # Regression test for https://github.com/NixOS/nixpkgs/issues/35415
     subtest "configuration files are recognized by systemd", sub {
