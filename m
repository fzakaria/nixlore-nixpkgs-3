From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/release-combined.nix: Adds missing aarch64 constituents
Date: Sun, 23 Dec 2018 04:58:41 +0000
Message-ID: <52721.patch.16316a12880b@nixpkgs.nixlore.dev>
In-Reply-To: <52721@nixpkgs.nixlore.dev>
References: <52721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52721/commits/16316a12880b16cd86f73eb9376b4d806bbcdd44
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will block channel advancing, even if it is limited support.
---
 nixos/release-combined.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 429afe2b145e..13f6e65b36d4 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -54,10 +54,12 @@ in rec {
         (all nixos.dummy)
         (all nixos.manual)
 
-        nixos.iso_minimal.x86_64-linux or []
-        nixos.iso_minimal.i686-linux or []
         nixos.iso_graphical.x86_64-linux or []
+        nixos.iso_minimal.aarch64-linux or []
+        nixos.iso_minimal.i686-linux or []
+        nixos.iso_minimal.x86_64-linux or []
         nixos.ova.x86_64-linux or []
+        nixos.sd_image.aarch64-linux or []
 
         #(all nixos.tests.containers)
         (all nixos.tests.containers-imperative)
