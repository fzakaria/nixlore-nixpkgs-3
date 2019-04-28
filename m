From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Removed child module refs from package
Date: Sun, 28 Apr 2019 16:50:23 +0000
Message-ID: <60380.patch.d75ec8961f74@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/d75ec8961f741041604e041bb5f893abdb851736
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox-pro/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
index 9b6f9334914a..43ed8124d2cd 100644
--- a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
@@ -1,4 +1,4 @@
-{ autoPatchelfHook, fetchurl, makeWrapper, nodePackages.asar, nss, stdenv, xorg.libxkbfile }:
+{ autoPatchelfHook, fetchurl, makeWrapper, nodePackages, nss, stdenv, xorg }:
 
 rambox-pro = stdenv.mkDerivation rec {
   name = "rambox-pro-${version}";
@@ -8,7 +8,7 @@ rambox-pro = stdenv.mkDerivation rec {
   dontStrip = true;
 
   buildInputs = [ nss xorg.libxkbfile ];
-  nativeBuildInputs = [ autoPatchelfHook nodePackages.asar makeWrapper ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
 
   src = fetchurl {
     url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
