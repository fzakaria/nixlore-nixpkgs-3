From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tests: make VM mac address deterministic
Date: Fri, 12 Apr 2019 07:54:34 +0000
Message-ID: <59342.patch.0886ea7c28c2@nixpkgs.nixlore.dev>
In-Reply-To: <59342@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342/commits/0886ea7c28c21d51829615dd99c2c6bb69c7ef69
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/build-vms.nix  | 1 +
 nixos/lib/qemu-flags.nix | 5 +----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index 6c92aa1ffa2f..7eeb2f0f7ab3 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -63,6 +63,7 @@ rec {
                   [ { address = "192.168.${toString fst}.${toString m.snd}";
                       prefixLength = 24;
                   } ];
+                  macAddress = "52:54:00:12:${zeroPad snd}:${zeroPad m.snd}";
                 });
             in
             { key = "ip-address";
diff --git a/nixos/lib/qemu-flags.nix b/nixos/lib/qemu-flags.nix
index 779f0377a512..12e7d485c997 100644
--- a/nixos/lib/qemu-flags.nix
+++ b/nixos/lib/qemu-flags.nix
@@ -1,11 +1,8 @@
 # QEMU flags shared between various Nix expressions.
 { pkgs }:
 
-let
+rec {
   zeroPad = n: if n < 10 then "0${toString n}" else toString n;
-in
-
-{
 
   qemuNICFlags = nic: net: machine:
     [ "-device virtio-net-pci,netdev=vlan${toString nic},mac=52:54:00:12:${zeroPad net}:${zeroPad machine}"
