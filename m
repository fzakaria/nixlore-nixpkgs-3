From: "Tim J. Baumann" <tim@timbaumann.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: fix dispatcherScripts example
Date: Wed, 01 Jan 2020 14:54:08 +0000
Message-ID: <76783.patch.36b98fdf26d3@nixpkgs.nixlore.dev>
In-Reply-To: <76783@nixpkgs.nixlore.dev>
References: <76783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76783/commits/36b98fdf26d39aa90b5a3ca423e8decc4ca307f4
X-GitHub-Login: timjb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, the example script didn't actually exit when the event type
didn't match "up".
---
 nixos/modules/services/networking/networkmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 53029b590677..a949e0e0ec3d 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -308,6 +308,7 @@ in {
 
                 if [ "$2" != "up" ]; then
                     logger "exit: event $2 != up"
+                    exit
                 fi
 
                 # coreutils and iproute are in PATH too
