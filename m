From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.rabbitmq: remove stdenv.shell in su
Date: Tue, 26 Nov 2019 18:53:29 +0000
Message-ID: <74285.patch.469a59bc83dd@nixpkgs.nixlore.dev>
In-Reply-To: <74285@nixpkgs.nixlore.dev>
References: <74285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74285/commits/469a59bc83dde027ad632af189d8126aab3883c8
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rabbitmq.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
index 8e7f34d06e32..e6f0ecbb130a 100644
--- a/nixos/tests/rabbitmq.nix
+++ b/nixos/tests/rabbitmq.nix
@@ -14,8 +14,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.start()
 
     machine.wait_for_unit("rabbitmq.service")
-    machine.wait_until_succeeds(
-        'su -s ${pkgs.stdenv.shell} rabbitmq -c "rabbitmqctl status"'
-    )
+    machine.wait_until_succeeds('su - rabbitmq -c "rabbitmqctl status"')
   '';
 })
