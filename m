From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-combined: readd keymap tests
Date: Sun, 09 Feb 2020 21:01:27 +0000
Message-ID: <79656.patch.bf4918137364@nixpkgs.nixlore.dev>
In-Reply-To: <79656@nixpkgs.nixlore.dev>
References: <79656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79656/commits/bf49181373643d3e2df1a06cb6e1efde1a2dec3e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are building just fine for a while now [0].
I restricted them from bulding on aarch64-linux because
there's still issues there.

[0]: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.keymap.dvorak.x86_64-linux/all
---
 nixos/release-combined.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index b46731863cab..641699818769 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -95,14 +95,12 @@ in rec {
         (all nixos.tests.env)
         (all nixos.tests.ipv6)
         (all nixos.tests.i3wm)
-        # 2018-06-06: keymap tests temporarily removed from tested job
-        # since non-deterministic failure are blocking the channel (#41538)
-        #(all nixos.tests.keymap.azerty)
-        #(all nixos.tests.keymap.colemak)
-        #(all nixos.tests.keymap.dvorak)
-        #(all nixos.tests.keymap.dvp)
-        #(all nixos.tests.keymap.neo)
-        #(all nixos.tests.keymap.qwertz)
+        (except ["aarch64-linux"] nixos.tests.keymap.azerty)
+        (except ["aarch64-linux"] nixos.tests.keymap.colemak)
+        (except ["aarch64-linux"] nixos.tests.keymap.dvorak)
+        (except ["aarch64-linux"] nixos.tests.keymap.dvp)
+        (except ["aarch64-linux"] nixos.tests.keymap.neo)
+        (except ["aarch64-linux"] nixos.tests.keymap.qwertz)
         (all nixos.tests.plasma5)
         (all nixos.tests.lightdm)
         (all nixos.tests.login)
