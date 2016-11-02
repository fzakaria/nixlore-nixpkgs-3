From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screenfetch: add bc dependency
Date: Wed, 02 Nov 2016 15:43:30 +0000
Message-ID: <20097.patch.3dc76ef40199@nixpkgs.nixlore.dev>
In-Reply-To: <20097@nixpkgs.nixlore.dev>
References: <20097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20097/commits/3dc76ef401994cdc267cb3815611f3c807c1ca6a
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/screenfetch/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/screenfetch/default.nix b/pkgs/tools/misc/screenfetch/default.nix
index a68918866641..c138261f9a33 100644
--- a/pkgs/tools/misc/screenfetch/default.nix
+++ b/pkgs/tools/misc/screenfetch/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, makeWrapper, coreutils, gawk, procps, gnused
-, findutils, xdpyinfo, xprop, gnugrep, ncurses
+, bc, findutils, xdpyinfo, xprop, gnugrep, ncurses
 }:
 
 stdenv.mkDerivation {
@@ -30,7 +30,8 @@ stdenv.mkDerivation {
       --prefix PATH : "${xdpyinfo}/bin" \
       --prefix PATH : "${xprop}/bin" \
       --prefix PATH : "${gnugrep}/bin" \
-      --prefix PATH : "${ncurses}/bin"
+      --prefix PATH : "${ncurses}/bin" \
+      --prefix PATH : "${bc}/bin"
   '';
 
   meta = {
