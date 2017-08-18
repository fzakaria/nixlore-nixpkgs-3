From: "Phil" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/usbguard: remove extra packages
Date: Fri, 18 Aug 2017 04:21:57 +0000
Message-ID: <28363.patch.3faf6d003368@nixpkgs.nixlore.dev>
In-Reply-To: <28363@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363/commits/3faf6d00336814754d9eb25aadc61e4437085b91
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users can override this by themselves.
---
 pkgs/top-level/all-packages.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1279f1b304f7..b81c3ef6f84f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12689,13 +12689,7 @@ with pkgs;
 
   upstart-check-config = callPackage ../os-specific/linux/upstart/check-config.nix {};
 
-  usbguard = usbguard_libgcrypt;
-
-  usbguard_libgcrypt = libsForQt5.callPackage ../os-specific/linux/usbguard {
-    libsodium = null;
-  };
-
-  usbguard_libsodium = libsForQt5.callPackage ../os-specific/linux/usbguard {
+  usbguard = libsForQt5.callPackage ../os-specific/linux/usbguard {
     libgcrypt = null;
   };
 
