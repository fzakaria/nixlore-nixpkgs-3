From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/networkmanager: load lateDevice NIC after NetworkManager starts
Date: Mon, 07 Dec 2026 13:05:36 +0000
Message-ID: <598758.patch.173ed912a5e7@nixpkgs.nixlore.dev>
In-Reply-To: <598758@nixpkgs.nixlore.dev>
References: <598758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598758/commits/173ed912a5e778fe0e36d0b79c952c54482af8db
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/networking/networkmanager.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index 510c4b92b779..b2d01b4ab547 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -210,10 +210,11 @@ let
     lateDevice = {
       name = "lateDevice";
       nodes.client = clientConfig {
-        # Like a NIC whose driver loads late: keep virtio_net from autoloading, load it 5s into boot.
+        # Like a NIC whose driver loads late: keep virtio_net from autoloading, load it 5s after NetworkManager starts.
         boot.kernelParams = [ "modprobe.blacklist=virtio_net" ];
         systemd.services.load-nic = {
           wantedBy = [ "multi-user.target" ];
+          after = [ "NetworkManager.service" ];
           serviceConfig.Type = "oneshot";
           script = "sleep 5; ${pkgs.kmod}/bin/modprobe virtio_net";
         };
