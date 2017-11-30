From: "Yell0w Ghost" <34014106+yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xfce.xfdesktop: fix #12832 gtk 2.24.31 regression
Date: Thu, 30 Nov 2017 13:17:45 +0000
Message-ID: <32204.patch.9d7095ae68fe@nixpkgs.nixlore.dev>
In-Reply-To: <32204@nixpkgs.nixlore.dev>
References: <32204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32204/commits/9d7095ae68fe0af65fa34e9c86010388e31ff983
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfdesktop.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfdesktop.nix b/pkgs/desktops/xfce/core/xfdesktop.nix
index 91e6361d8ad0..88750ac7e9a5 100644
--- a/pkgs/desktops/xfce/core/xfdesktop.nix
+++ b/pkgs/desktops/xfce/core/xfdesktop.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   patches =
     [
-      (fetchurl {
+      (fetchpatch {
       url = https://git.xfce.org/xfce/xfdesktop/patch?id=157f5b55cfc3629d595ef38984278de5915aac27;
       sha256 = "07yvhci0yccbxnqymh2cf49j8yc0jsw147mnjzw9iy4kghj2rqxj";})
     ];
