From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/release-combined: disable amazonImage"
Date: Fri, 25 Dec 2026 20:31:23 +0000
Message-ID: <607368.patch.cce6d8279a8e@nixpkgs.nixlore.dev>
In-Reply-To: <607368@nixpkgs.nixlore.dev>
References: <607368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607368/commits/cce6d8279a8ea786ff4d8b8b9867c4f684d07b05
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 887fc131421819c77050d2886b01e97f47b85dd4.

This got fixed by https://github.com/NixOS/nixpkgs/pull/607347.
---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 0829526a42bd..308a674c1072 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -72,7 +72,7 @@ rec {
         [ "nixos.channel" ]
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
-        #(onSystems [ "x86_64-linux" "aarch64-linux" ] "nixos.amazonImage") # https://hydra.nixos.org/build/357915542/step/27/log
+        (onSystems [ "x86_64-linux" "aarch64-linux" ] "nixos.amazonImage")
         (onFullSupported "nixos.iso_graphical")
         (onFullSupported "nixos.manual")
         (onSystems [ "aarch64-linux" ] "nixos.sd_image")
