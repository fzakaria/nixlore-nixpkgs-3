From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdfonts: 0.7.0 -> 0.8.0
Date: Fri, 12 Aug 2016 12:35:03 +0000
Message-ID: <17693.patch.5105540bc63c@nixpkgs.nixlore.dev>
In-Reply-To: <17693@nixpkgs.nixlore.dev>
References: <17693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17693/commits/5105540bc63c6225ed4f216a2bdf556966e49312
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/nerdfonts/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
index 1f8d17509f74..894325e5b7fe 100644
--- a/pkgs/data/fonts/nerdfonts/default.nix
+++ b/pkgs/data/fonts/nerdfonts/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchFromGitHub, bash, which }:
+{ stdenv, fetchFromGitHub, bash, which, withFont ? "" }:
 
 stdenv.mkDerivation rec {
-  version = "0.7.0";
+  version = "0.8.0";
   name = "nerdfonts-${version}";
   src = fetchFromGitHub {
     owner = "ryanoasis";
     repo = "nerd-fonts";
     rev = version;
-    sha256 = "0q2h8hpkbid8idi2kvzx5bnhyh65y51k02g7xpv3drjqj08cz7y0";
+    sha256 = "0n7idfk4460j8g0rw73hzz195pdh4c916hpc5r6dxpvgcmvryzc5";
   };
   dontPatchShebangs = true;
   buildInputs = [ which ];
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   '';
   installPhase = ''
     mkdir -p $out/share/fonts/truetype
-    ./install.sh
+    ./install.sh ${withFont}
   '';
   meta = with stdenv.lib; {
     description = "Nerd Fonts is a project that attempts to patch as many developer targeted and/or used fonts as possible. The patch is to specifically add a high number of additional glyphs from popular 'iconic fonts' such as Font Awesome, Devicons, Octicons, and others.";
