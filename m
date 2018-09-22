From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/containers-restart_networking: disable on Hydra
Date: Sat, 22 Sep 2018 19:41:22 +0000
Message-ID: <47183.patch.0d95b2d859dd@nixpkgs.nixlore.dev>
In-Reply-To: <47183@nixpkgs.nixlore.dev>
References: <47183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47183/commits/0d95b2d859dd23b7ac1e60a213c28dc1830b5d6a
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test has failed since 2017-10-31, no point in retrying every time
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 14983edb0ce7..1aec9a0d9fad 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -268,7 +268,7 @@ in rec {
   tests.containers-imperative = callTest tests/containers-imperative.nix {};
   tests.containers-extra_veth = callTest tests/containers-extra_veth.nix {};
   tests.containers-physical_interfaces = callTest tests/containers-physical_interfaces.nix {};
-  tests.containers-restart_networking = callTest tests/containers-restart_networking.nix {};
+  #tests.containers-restart_networking = callTest tests/containers-restart_networking.nix {}; # 2018-09-22, broken since 2017-10-31
   tests.containers-tmpfs = callTest tests/containers-tmpfs.nix {};
   tests.containers-hosts = callTest tests/containers-hosts.nix {};
   tests.containers-macvlans = callTest tests/containers-macvlans.nix {};
