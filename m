From: "Eshin Kunishima" <ek@esh.ink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inconsolata: inherit source and version from google-fonts
Date: Thu, 23 Nov 2017 07:26:29 +0000
Message-ID: <31960.patch.d155bf8f800c@nixpkgs.nixlore.dev>
In-Reply-To: <31960@nixpkgs.nixlore.dev>
References: <31960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31960/commits/d155bf8f800cbc3f144955ecf0d8e445ce5c4c59
X-GitHub-Login: mikoim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/inconsolata/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/fonts/inconsolata/default.nix b/pkgs/data/fonts/inconsolata/default.nix
index b3a04a163cad..e1544787b726 100644
--- a/pkgs/data/fonts/inconsolata/default.nix
+++ b/pkgs/data/fonts/inconsolata/default.nix
@@ -1,24 +1,14 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, google-fonts }:
 
 stdenv.mkDerivation rec {
   name = "inconsolata-${version}";
-  version = "2.001";
 
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "fonts";
-    rev = "4c3e95c802f8f12b78869ff50d552014de63f9c1";
-    sha256 = "1ndmsf4c0k36dakmps0vr7hhg5ss8m7ywja7v55xdrinvli58v2f";
-  };
+  inherit (google-fonts) src version;
 
   installPhase = ''
     install -m644 --target $out/share/fonts/truetype/inconsolata -D $src/ofl/inconsolata/*.ttf
   '';
 
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = "04pdg5lzdid4b0gbzykia2jaiajc6pdbv5r8ml5ya9alyw30xza6";
-
   meta = with stdenv.lib; {
     homepage = http://www.levien.com/type/myfonts/inconsolata.html;
     description = "A monospace font for both screen and print";
