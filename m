From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Cross building raspberrypi-wireless
Date: Sat, 18 Jan 2020 23:10:29 +0000
Message-ID: <77999.patch.85f325a2faa3@nixpkgs.nixlore.dev>
In-Reply-To: <77999@nixpkgs.nixlore.dev>
References: <77999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77999/commits/85f325a2faa31568ac22847ad7bbe9acb913239c
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/firmware/raspberrypi-wireless/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
index 0918279cc9a9..9bfcbb66801a 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   # Unpack the debian package
   unpackCmd = ''
     if ! [[ "$curSrc" =~ \.deb$ ]]; then return 1; fi
-    ar -xf "$curSrc"
+    $AR -xf "$curSrc"
     tar -xf data.tar.xz
   '';
 
