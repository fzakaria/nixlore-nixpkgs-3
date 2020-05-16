From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/bind: removed unnecessary grep
Date: Sat, 16 May 2020 20:10:20 +0000
Message-ID: <87973.patch.d07535094655@nixpkgs.nixlore.dev>
In-Reply-To: <87973@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973/commits/d07535094655fc666e806b5df83f356a6e95ad6f
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bind.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index 7234f56a1c3a..82de542703aa 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -23,6 +23,6 @@ import ./make-test-python.nix {
   testScript = ''
     machine.wait_for_unit("bind.service")
     machine.wait_for_open_port(53)
-    machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
+    machine.succeed("host 192.168.0.1 127.0.0.1")
   '';
 }
