From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update linux-grsecurity.nix
Date: Wed, 17 Aug 2016 16:12:05 +0000
Message-ID: <17802.patch.55ba79abe650@nixpkgs.nixlore.dev>
In-Reply-To: <17802@nixpkgs.nixlore.dev>
References: <17802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17802/commits/55ba79abe650bc081deb41423d9d67e944566069
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for #17801
---
 pkgs/os-specific/linux/kernel/linux-grsecurity.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-grsecurity.nix b/pkgs/os-specific/linux/kernel/linux-grsecurity.nix
index be84d5f76da1..bce591f44d38 100644
--- a/pkgs/os-specific/linux/kernel/linux-grsecurity.nix
+++ b/pkgs/os-specific/linux/kernel/linux-grsecurity.nix
@@ -2,7 +2,7 @@
 
 import ./generic.nix (args // rec {
   version = "4.7";
-  modDirVersion = "4.7.0";
+  modDirVersion = "4.7.0-grsec";
   extraMeta.branch = "4.7";
 
   src = fetchurl {
