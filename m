From: "Moritz Kiefer" <moritz.kiefer@purelyfunctional.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs: Do not mark as broken
Date: Sat, 21 Oct 2017 07:34:10 +0000
Message-ID: <30641.patch.6cfd76498b14@nixpkgs.nixlore.dev>
In-Reply-To: <30641@nixpkgs.nixlore.dev>
References: <30641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30641/commits/6cfd76498b14b9f4929adcce4195e338b31dcb29
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed in #30214
---
 pkgs/development/compilers/ghcjs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index aff9cd9711b8..ff989ea22c40 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -2,5 +2,4 @@
 
 bootPkgs.callPackage ./base.nix {
   inherit bootPkgs;
-  broken = true;  # https://hydra.nixos.org/build/62184741
 }
