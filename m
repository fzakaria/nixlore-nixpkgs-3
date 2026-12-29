From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] systemd: drop journald remote tests from passthru
Date: Tue, 29 Dec 2026 12:28:03 +0000
Message-ID: <608913.patch.1c83febfe63f@nixpkgs.nixlore.dev>
In-Reply-To: <608913@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913/commits/1c83febfe63fd97e4befdc903a1d56d09fe3993e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These now need to build a custom systemd, which we don't want to do each systemd update.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4b51c65795c5..3259389a3220 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -866,8 +866,6 @@ stdenv.mkDerivation (finalAttrs: {
           initrd-network-openvpn
           systemd-initrd-vlan
           systemd-journal
-          systemd-journal-gateway
-          systemd-journal-upload
           # systemd-machinectl # broken on master
           systemd-networkd
           systemd-networkd-bridge
