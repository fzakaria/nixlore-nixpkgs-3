From: "Vladimir Still" <xstill@mail.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "Enable dmeventd"
Date: Sun, 31 Aug 2014 21:11:17 +0000
Message-ID: <3914.patch.6b61bb463b2c@nixpkgs.nixlore.dev>
In-Reply-To: <3914@nixpkgs.nixlore.dev>
References: <3914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3914/commits/6b61bb463b2c10eb7b04cc256064f3cb0f17bdab
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit eecfa6d657380ec52d34017da0fde37332a182a8.
It breaks build of extra utils:
https://github.com/NixOS/nixpkgs/issues/3913
---
 pkgs/os-specific/linux/lvm2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 739b47bf91d0..96f8dbf57841 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
   };
 
   configureFlags =
-    "--disable-readline --enable-udev_rules --enable-udev_sync --enable-pkgconfig --enable-applib --enable-dmeventd --enable-cmdlib";
+    "--disable-readline --enable-udev_rules --enable-udev_sync --enable-pkgconfig --enable-applib";
 
   buildInputs = [ pkgconfig udev ];
 
