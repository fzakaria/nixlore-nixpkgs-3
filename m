From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: 3.10.2.0 -> 3.10.3.0
Date: Thu, 01 Feb 2018 18:04:52 +0000
Message-ID: <34434.c362351582@nixpkgs.nixlore.dev>
In-Reply-To: <34434@nixpkgs.nixlore.dev>
References: <34434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34434#issuecomment-362351582
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! Only thing is the `uhdImagesName` wasn't bumped:
```diff
From e42c827e2a7bb212ee0ac17e2d082734806a92f5 Mon Sep 17 00:00:00 2001
From: Luke Adams <luke.adams@belljar.io>
Date: Thu, 1 Feb 2018 11:52:16 -0600
Subject: [PATCH] bump uhd images version

---
 pkgs/development/tools/misc/uhd/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/uhd/default.nix b/pkgs/development/tools/misc/uhd/default.nix
index 8f7ef254cf8..25796561f71 100644
--- a/pkgs/development/tools/misc/uhd/default.nix
+++ b/pkgs/development/tools/misc/uhd/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "EttusResearch";
     repo = "uhd";
-    rev = "release_003_010_003_000";
+    rev = "release_003_010_003_000"; # Also bump `uhdImagesName` below
     sha256 = "1aj8qizbyz4shwawj3qlhl6pyyda59hhgm9cwrj7s5kfdi4vdlc3";
   };
 
@@ -31,11 +31,12 @@ stdenv.mkDerivation rec {
   # Build only the host software
   preConfigure = "cd host";
 
-  # Firmware images are downloaded (pre-built)
-  uhdImagesName = "uhd-images_003.007.003-release";
+  # Firmware images are downloaded (pre-built) from:
+  # http://files.ettus.com/binaries/images/
+  uhdImagesName = "uhd-images_003.010.003.000-release";
   uhdImagesSrc = fetchurl {
-    url = "http://files.ettus.com/binaries/maint_images/archive/${uhdImagesName}.tar.gz";
-    sha256 = "1pv5c5902041494z0jfw623ca29pvylrw5klybbhklvn5wwlr6cv";
+    url = "http://files.ettus.com/binaries/images/${uhdImagesName}.tar.gz";
+    sha256 = "198awvw6zsh19ydgx5qry5yc6yahdval9wjrsqbyj51pnr6s5qvy";
   };
 
   postPhases = [ "installFirmware" ];
-- 
2.15.1
```
May be helpful to add the following to prevent this issue in the future:
```nix
let
  uhdVer = "003_010_003_000";
in
...
  src = fetchFromGitHub {
    rev = "release_${uhdVer}";
  ...
  uhdImagesName = "uhd-images_${lib.replaceStrings ["_"] ["."] uhdVer}-release";
```
Or wherabouts
