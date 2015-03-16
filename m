From: "Bence Fabian" <begnoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove /usr prefix in postInstall
Date: Mon, 16 Mar 2015 16:51:00 +0000
Message-ID: <6835.patch.66e5b36378ad@nixpkgs.nixlore.dev>
In-Reply-To: <6835@nixpkgs.nixlore.dev>
References: <6835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6835/commits/66e5b36378ad2e2abc1e79b90d7f238f92981591
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-firmware/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-firmware/default.nix
index f1d73ac245a4..9802992434ec 100644
--- a/pkgs/os-specific/linux/alsa-firmware/default.nix
+++ b/pkgs/os-specific/linux/alsa-firmware/default.nix
@@ -22,11 +22,11 @@ stdenv.mkDerivation rec {
   postInstall = ''
     # These are lifted from the Arch PKGBUILD
     # remove files which conflicts with linux-firmware
-    rm -rf $out/usr/lib/firmware/{ct{efx,speq}.bin,ess,korg,sb16,yamaha}
+    rm -rf $out/lib/firmware/{ct{efx,speq}.bin,ess,korg,sb16,yamaha}
     # remove broken symlinks (broken upstream)
-    rm -rf $out/usr/lib/firmware/turtlebeach
+    rm -rf $out/lib/firmware/turtlebeach
     # remove empty dir
-    rm -rf $out/usr/bin
+    rm -rf $out/bin
   '';
 
   meta = {
