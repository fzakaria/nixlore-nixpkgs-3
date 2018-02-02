From: "Michael Raitza" <spacefrogg-github@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer-tools: Fix missing extraBuildFlags reference
Date: Fri, 02 Feb 2018 14:04:06 +0000
Message-ID: <34527.patch.32894801a10a@nixpkgs.nixlore.dev>
In-Reply-To: <34527@nixpkgs.nixlore.dev>
References: <34527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34527/commits/32894801a10a37f958d80bde522bd0a81abcd8e1
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Installations that need special build options or includes did not evaluate
 during calling nixos-install due to a missing reference to the
 extraBuildFlags variable.
---
 nixos/modules/installer/tools/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index f994d5b4bde1..5f2a76bef2b8 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -157,7 +157,7 @@ mkfifo $system_closure
 
 if [ -z "$closure" ]; then
     expr="(import <nixpkgs/nixos> {}).system"
-    system_root="$(nix-build -E "$expr")"
+    system_root="$(nix-build "${extraBuildFlags[@]}" -E "$expr")"
     system_closure="$(closure "$expr")"
 else
     system_root=$closure
