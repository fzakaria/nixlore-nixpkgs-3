From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-bash-completions: 0.1 -> 0.2
Date: Sun, 19 Nov 2017 18:54:54 +0000
Message-ID: <31836.patch.f17e79104d8d@nixpkgs.nixlore.dev>
In-Reply-To: <31836@nixpkgs.nixlore.dev>
References: <31836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31836/commits/f17e79104d8d38d53424117166948e8927c67afe
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix stray print debugging line which stopped the script from working.

(cherry picked from commit f8ca4db1b80437183db2bae121ae98020f48c6b0)
---
 pkgs/shells/nix-bash-completions/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/shells/nix-bash-completions/default.nix b/pkgs/shells/nix-bash-completions/default.nix
index e85a37fb0536..cfe31e4c177c 100644
--- a/pkgs/shells/nix-bash-completions/default.nix
+++ b/pkgs/shells/nix-bash-completions/default.nix
@@ -1,26 +1,26 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  version = "0.1";
+  version = "0.2";
   name = "nix-bash-completions-${version}";
 
   src = fetchFromGitHub {
     owner = "hedning";
     repo = "nix-bash-completions";
     rev = "v${version}";
-    sha256 = "1gb6fmnask1xmjv5j5x0jb505lyp0p4lx2kbibfnb2gi57wapxaz";
+    sha256 = "0clr3c0zf73pnabab4n5b5x8cd2yilksvvlp4i0rj0cfbr1pzxgr";
   };
 
   installPhase = ''
     mkdir -p $out/share/bash-completion/completions
-    cp _* $out/share/bash-completion/completions
+    cp _nix $out/share/bash-completion/completions
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://github.com/hedning/nix-bash-completions;
     description = "Bash completions for Nix, NixOS, and NixOps";
-    license = stdenv.lib.licenses.bsd3;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = with stdenv.lib.maintainers; [ hedning ];
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ hedning ];
   };
 }
