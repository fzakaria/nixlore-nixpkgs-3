From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.snips-sh: check that the SSH host key survives a reboot
Date: Tue, 29 Dec 2026 18:45:10 +0000
Message-ID: <609059.patch.a13f36ea3925@nixpkgs.nixlore.dev>
In-Reply-To: <609059@nixpkgs.nixlore.dev>
References: <609059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609059/commits/a13f36ea3925bd78ffdbc381228eecbda39b56b9
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/snips-sh.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/snips-sh.nix b/nixos/tests/snips-sh.nix
index 04e40472e412..051e7544d2de 100644
--- a/nixos/tests/snips-sh.nix
+++ b/nixos/tests/snips-sh.nix
@@ -18,6 +18,14 @@
     machine.wait_for_unit("snips-sh.service")
     machine.wait_for_open_port(8080)
     machine.succeed("curl --fail http://localhost:8080")
+
+    with subtest("SSH host key survives a reboot"):
+        host_key_hash = machine.succeed("sha256sum /var/lib/snips-sh/data/keys/snips")
+        machine.shutdown()
+        machine.start()
+        machine.wait_for_unit("snips-sh.service")
+        machine.wait_for_open_port(8080)
+        t.assertEqual(host_key_hash, machine.succeed("sha256sum /var/lib/snips-sh/data/keys/snips"))
   '';
 
   meta.maintainers = with lib.maintainers; [
