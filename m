From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectrwm: 2.6.2 -> 2.7.2
Date: Mon, 17 Aug 2015 07:25:41 +0000
Message-ID: <9290.patch.f51546888d64@nixpkgs.nixlore.dev>
In-Reply-To: <9290@nixpkgs.nixlore.dev>
References: <9290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9290/commits/f51546888d64ab1cae7a444e764589c41abc4577
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/spectrwm/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/spectrwm/default.nix b/pkgs/applications/window-managers/spectrwm/default.nix
index ad6fcddf5be4..39825e37f30f 100644
--- a/pkgs/applications/window-managers/spectrwm/default.nix
+++ b/pkgs/applications/window-managers/spectrwm/default.nix
@@ -15,13 +15,14 @@
 
 stdenv.mkDerivation rec {
   name = "spectrwm-${version}";
-  version = "2.6.2";
+  version = "2.7.2";
 
   src = fetchurl {
-    url = "https://github.com/conformal/spectrwm/archive/SPECTRWM_2_6_2.tar.gz";
-    sha256 = "1pc9p3vwa4bsv76myqkqhp4cxspr72s5igi7cs9xrpd4xx6xc90s";
+    url = "https://github.com/conformal/spectrwm/archive/SPECTRWM_2_7_2.tar.gz";
+    sha256 = "1yssqnhxlfl1b60gziqp8c5pzs1lr8p6anrnp9ga1zfdql3b7993";
   };
 
+
   buildInputs = [
     libX11
     libxcb
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
     xcbutilwm
   ];
 
-  sourceRoot = "spectrwm-SPECTRWM_2_6_2/linux";
+  sourceRoot = "spectrwm-SPECTRWM_2_7_2/linux";
   makeFlags="PREFIX=$(out)";
   installPhase = "PREFIX=$out make install";
 
