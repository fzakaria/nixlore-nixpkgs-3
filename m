From: "Severen Redwood" <severen@shrike.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adapta-gtk-theme: 3.21.2 -> 3.21.3.1
Date: Tue, 21 Jun 2016 10:41:22 +0000
Message-ID: <16392.patch.d6f4ac850cb0@nixpkgs.nixlore.dev>
In-Reply-To: <16392@nixpkgs.nixlore.dev>
References: <16392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16392/commits/d6f4ac850cb0894659e62818aa0cd49d4c1b71dd
X-GitHub-Login: severen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/adapta/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
index 96c43af84854..f31543b38a04 100644
--- a/pkgs/misc/themes/adapta/default.nix
+++ b/pkgs/misc/themes/adapta/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, gtk-engine-murrine }:
+{ stdenv, fetchgit, autoreconfHook, gtk-engine-murrine }:
 
 stdenv.mkDerivation rec {
   name = "adapta-gtk-theme-${version}";
-  version = "3.21.2";
+  version = "3.21.3.1";
 
   meta = with stdenv.lib; {
     description = "An adaptive GTK+ theme based on Material Design";
@@ -12,11 +12,10 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.SShrike ];
   };
 
-  src = fetchFromGitHub {
-    owner = "tista500";
-    repo = "Adapta";
-    rev = "c48da995abc46087c22b05d2cdb0975d10774641";
-    sha256 = "17w9nsrwqwgafswyvhc5h8ld2ggi96ix5fjv6yf1hfz3l1ln9qg7";
+  src = fetchgit {
+    url = "https://github.com/tista500/Adapta";
+    rev = "refs/tags/${version}";
+    sha256 = "11xbwg82x9qzk5a2p5fi9mhi3ij220ij6v45id6rzzc8bs51jach";
   };
 
   preferLocalBuild = true;
