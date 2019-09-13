From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: experimental 0.17.52 -> 0.17.68
Date: Fri, 13 Sep 2019 21:07:36 +0000
Message-ID: <68704.patch.209733c3d6d5@nixpkgs.nixlore.dev>
In-Reply-To: <68704@nixpkgs.nixlore.dev>
References: <68704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68704/commits/209733c3d6d506466710cb005f0dadce54ca9423
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 40df1b83cbc9..fccd3f623d47 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, makeWrapper
-, alsaLib, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL
+, alsaLib, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL, libpulseaudio
 , factorio-utils
 , releaseType
 , mods ? []
@@ -53,11 +53,11 @@ let
     x86_64-linux = let bdist = bdistForArch { inUrl = "linux64"; inTar = "x64"; }; in {
       alpha = {
         stable        = bdist { sha256 = "0b4hbpdcrh5hgip9q5dkmw22p66lcdhnr0kmb0w5dw6yi7fnxxh0"; version = "0.16.51"; withAuth = true; };
-        experimental  = bdist { sha256 = "1q66chnxsdlaz1bj3al62iikyxvknj1vkwh5bcc46favy4wpqpzz"; version = "0.17.52"; withAuth = true; };
+        experimental  = bdist { sha256 = "02ipf6qhdkix5zh0n6xbr34ixk96cy0gjzr3a4n7niga6adiqqw3"; version = "0.17.68"; withAuth = true; };
       };
       headless = {
         stable        = bdist { sha256 = "0zrnpg2js0ysvx9y50h3gajldk16mv02dvrwnkazh5kzr1d9zc3c"; version = "0.16.51"; };
-        experimental  = bdist { sha256 = "03nv0qagv5pmqqbisf0hq6cb5rg2ih37lzkvcxihnnw72r78li94"; version = "0.17.52"; };
+        experimental  = bdist { sha256 = "11gf7ii5lg1g8ln7za2jmg8mikjlrf2dprr7mcww8c3r977fmq1v"; version = "0.17.68"; };
       };
       demo = {
         stable        = bdist { sha256 = "0zf61z8937yd8pyrjrqdjgd0rjl7snwrm3xw86vv7s7p835san6a"; version = "0.16.51"; };
@@ -185,6 +185,7 @@ let
         libXrandr
         libXi
         libGL
+        libpulseaudio
       ];
 
       installPhase = base.installPhase + ''
