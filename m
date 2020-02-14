From: "btlvr" <btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fixed QT problem
Date: Fri, 14 Feb 2020 22:58:35 +0000
Message-ID: <80144.patch.b6cd663af05c@nixpkgs.nixlore.dev>
In-Reply-To: <80144@nixpkgs.nixlore.dev>
References: <80144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80144/commits/b6cd663af05ce48a6caf0093b028263d49ab959c
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/inspectrum/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/inspectrum/default.nix b/pkgs/applications/radio/inspectrum/default.nix
index ef4bd6129a84..d1bf7c70e591 100644
--- a/pkgs/applications/radio/inspectrum/default.nix
+++ b/pkgs/applications/radio/inspectrum/default.nix
@@ -7,9 +7,11 @@
 , qt5
 , gnuradio
 , liquid-dsp
+, mkDerivation
+, wrapQtAppsHook
 }:
 
-stdenv.mkDerivation {
+mkDerivation {
   name = "inspectrum-unstable-2017-05-31";
 
   src = fetchFromGitHub {
@@ -19,7 +21,7 @@ stdenv.mkDerivation {
     sha256 = "1fvnr8gca25i6s9mg9b2hyqs0zzr4jicw13mimc9dhrgxklrr1yv";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig wrapQtAppsHook ];
   buildInputs = [
     cmake
     qt5.qtbase
