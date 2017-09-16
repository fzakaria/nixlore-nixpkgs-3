From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/release-combined: remove basic kernel tests
Date: Sat, 16 Sep 2017 10:01:14 +0000
Message-ID: <29462.patch.e05459584e25@nixpkgs.nixlore.dev>
In-Reply-To: <29462@nixpkgs.nixlore.dev>
References: <29462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29462/commits/e05459584e25e6917234e987e8133993f4707f26
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably, breaking linux-latest should not block a release.  Also, booting
the kernel + basic sanity checking is implicitly exercised by every other
vm test.
---
 nixos/release-combined.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9a64d32e66c1..f61d80f55991 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -94,8 +94,6 @@ in rec {
         (all nixos.tests.keymap.neo)
         (all nixos.tests.keymap.qwertz)
         nixos.tests.plasma5.x86_64-linux # avoid big build on i686
-        (all nixos.tests.kernel-latest)
-        (all nixos.tests.kernel-lts)
         #(all nixos.tests.lightdm)
         (all nixos.tests.login)
         (all nixos.tests.misc)
