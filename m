From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/release-combined: add gnome3 test for wayland
Date: Tue, 06 Aug 2019 22:39:27 +0000
Message-ID: <66236.patch.71d42da8f5d8@nixpkgs.nixlore.dev>
In-Reply-To: <66236@nixpkgs.nixlore.dev>
References: <66236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66236/commits/71d42da8f5d829c67efd65690756640c45d90b8b
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be ensuring that this session functions
as well because it's default.
---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9b150f12eeca..a457605834f8 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -69,6 +69,7 @@ in rec {
         (all nixos.tests.firefox)
         (all nixos.tests.firewall)
         (except ["aarch64-linux"] nixos.tests.gnome3-xorg)
+        (except ["aarch64-linux"] nixos.tests.gnome3)
         (except ["aarch64-linux"] nixos.tests.pantheon)
         nixos.tests.installer.zfsroot.x86_64-linux or [] # ZFS is 64bit only
         (except ["aarch64-linux"] nixos.tests.installer.lvm)
