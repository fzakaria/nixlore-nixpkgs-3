From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] linuxPackages.mxu11x0: Mark broken on >= 4.13
Date: Fri, 22 Sep 2017 15:05:30 +0000
Message-ID: <29669.patch.f5daefbef66d@nixpkgs.nixlore.dev>
In-Reply-To: <29669@nixpkgs.nixlore.dev>
References: <29669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29669/commits/f5daefbef66d620e6ac8c0e1ccb58112ee1e803c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/61465503
(cherry picked from commit 779aea8868bfee566243cf16f890c7e907fc9ac0)
---
 pkgs/os-specific/linux/mxu11x0/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mxu11x0/default.nix b/pkgs/os-specific/linux/mxu11x0/default.nix
index d21bed7cbe4a..1bf7c8467326 100644
--- a/pkgs/os-specific/linux/mxu11x0/default.nix
+++ b/pkgs/os-specific/linux/mxu11x0/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation {
     license = licenses.gpl1;
     maintainers = with maintainers; [ uralbash ];
     platforms = platforms.linux;
-    broken = (versionOlder kernel.version "4.9");
+    broken = versionOlder kernel.version "4.9" || !versionOlder kernel.version "4.13";
   };
 }
