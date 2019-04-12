From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tests: fix interface numbering
Date: Fri, 12 Apr 2019 07:54:35 +0000
Message-ID: <59342.patch.eda318ad2d44@nixpkgs.nixlore.dev>
In-Reply-To: <59342@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342/commits/eda318ad2d441bd85dcff711598d5be4d7a0855b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... when qemu.networkingOptions is overriden and thus there is no
default SLIRP interface.
---
 nixos/lib/build-vms.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
index 7eeb2f0f7ab3..57caafc8ea8f 100644
--- a/nixos/lib/build-vms.nix
+++ b/nixos/lib/build-vms.nix
@@ -57,9 +57,15 @@ rec {
       nodes_ = flip map machinesNumbered (m: nameValuePair m.fst
         [ ( { config, nodes, ... }:
             let
+              # Hack: if eth0 is not used by the default slirp configuration then the first
+              # managed interface should be eth0 and not eth1
+              offset = if config.virtualisation.qemu.networkingOptions != "" then 1 else 0;
               interfacesNumbered = zipLists config.virtualisation.vlans (range 1 255);
               interfaces = flip map interfacesNumbered ({ fst, snd }:
-                nameValuePair "eth${toString snd}" { ipv4.addresses =
+                let
+                  snd2 = snd - offset;
+                in
+                nameValuePair "eth${toString snd2}" { ipv4.addresses =
                   [ { address = "192.168.${toString fst}.${toString m.snd}";
                       prefixLength = 24;
                   } ];
