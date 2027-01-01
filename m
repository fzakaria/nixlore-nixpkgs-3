From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.snips-sh: check that the SSH host key survives a reboot
Date: Fri, 01 Jan 2027 13:35:03 +0000
Message-ID: <610154.patch.21407604fee4@nixpkgs.nixlore.dev>
In-Reply-To: <610154@nixpkgs.nixlore.dev>
References: <610154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610154/commits/21407604fee4cfce89deb8fc6df0ac62f8ce8985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a13f36ea3925bd78ffdbc381228eecbda39b56b9)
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
