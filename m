From: "Silvio Frischknecht" <github@lupux.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libkscreen: fix add kwayland dependency
Date: Thu, 07 Apr 2016 15:28:06 +0000
Message-ID: <14517.patch.66683e730cc2@nixpkgs.nixlore.dev>
In-Reply-To: <14517@nixpkgs.nixlore.dev>
References: <14517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14517/commits/66683e730cc2c3b4720d0ff5b3427adcc0e279e0
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/plasma-5.6/libkscreen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/kde-5/plasma-5.6/libkscreen/default.nix b/pkgs/desktops/kde-5/plasma-5.6/libkscreen/default.nix
index 9fccbd6834c3..45cc6eff1425 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/libkscreen/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/libkscreen/default.nix
@@ -2,6 +2,7 @@
 , extra-cmake-modules
 , libXrandr
 , qtx11extras
+, kwayland
 }:
 
 plasmaPackage {
@@ -11,6 +12,7 @@ plasmaPackage {
   ];
   buildInputs = [
     libXrandr
+    kwayland
   ];
   propagatedBuildInputs = [
     qtx11extras
