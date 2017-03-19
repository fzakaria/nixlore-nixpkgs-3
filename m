From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bevelbar: use fetchFromGitHub
Date: Sun, 19 Mar 2017 19:15:35 +0000
Message-ID: <24072.patch.902e85141ffd@nixpkgs.nixlore.dev>
In-Reply-To: <24072@nixpkgs.nixlore.dev>
References: <24072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24072/commits/902e85141ffd68d36f2fac5602ef14a56ce8dba3
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/bevelbar/default.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/bevelbar/default.nix b/pkgs/applications/window-managers/bevelbar/default.nix
index f75c6005b5ae..b7bc76284880 100644
--- a/pkgs/applications/window-managers/bevelbar/default.nix
+++ b/pkgs/applications/window-managers/bevelbar/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchurl, libX11, libXrandr, libXft }:
+{ stdenv, fetchFromGitHub, libX11, libXrandr, libXft }:
 
 stdenv.mkDerivation rec {
-  name = "${repo}-${version}";
+  name = "bevelbar-${version}";
   version = "16.11";
-  repo = "bevelbar";
-  repoOwner = "vain";
 
-  src = fetchurl {
-    url = "https://github.com/${repoOwner}/${repo}/archive/v${version}.tar.gz";
-    sha256 = "0pxj54qkw2nsci6x36my47n555d23618h8gzmim4djdyw1yybd0n";
+  src = fetchFromGitHub {
+    owner = "vain";
+    repo = "bevelbar";
+    rev = "v${version}";
+    sha256 = "1hbwg3vdxw9fyshy85skv476p0zr4ynvhcz2xkijydpzm2j3rmjm";
   };
 
   buildInputs = [ libX11 libXrandr libXft ];
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "An X11 status bar with fancy schmancy 1985-ish beveled borders";
-    homepage = "https://github.com/${repoOwner}/${repo}";
+    inherit (src.meta) homepage;
     license = licenses.mit;
     platforms = platforms.all;
     maintainers = [ maintainers.neeasade ];
