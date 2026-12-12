From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking: remove sleeps after stopping scripted virtual interfaces
Date: Sat, 12 Dec 2026 23:11:48 +0000
Message-ID: <601584.patch.e2dbad3bcbb2@nixpkgs.nixlore.dev>
In-Reply-To: <601584@nixpkgs.nixlore.dev>
References: <601584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601584/commits/e2dbad3bcbb2c68045139687f3f4ac5777cc2785
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 nixos/tests/networking/networkd-and-scripted.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index 995b4421874b..c20347a65812 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1216,9 +1216,7 @@ let
       + lib.optionalString (!networkd) ''
         with subtest("Test interfaces' addresses clean up"):
             machine.succeed("systemctl stop network-addresses-tap0")
-            machine.sleep(10)
             machine.succeed("systemctl stop network-addresses-tun0")
-            machine.sleep(10)
             residue = machine.succeed("ip tuntap list | sort").strip()
             assert (
                 residue == targetList
@@ -1228,11 +1226,8 @@ let
 
         with subtest("Test interfaces clean up"):
             machine.succeed("systemctl stop tap0-netdev")
-            machine.sleep(10)
             machine.succeed("systemctl stop tun0-netdev")
-            machine.sleep(10)
             machine.succeed("systemctl stop tun1-netdev")
-            machine.sleep(10)
             machine.succeed("systemctl stop tun2-netdev")
             machine.sleep(10)
             residue = machine.succeed("ip tuntap list")
