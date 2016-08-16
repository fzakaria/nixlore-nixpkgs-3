From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] plotutils: disable i686 tests
Date: Tue, 16 Aug 2016 12:48:13 +0000
Message-ID: <17778.patch.f5f6a4a61cf2@nixpkgs.nixlore.dev>
In-Reply-To: <17778@nixpkgs.nixlore.dev>
References: <17778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17778/commits/f5f6a4a61cf2c53eb24dd8672fe872c9d5048cb0
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/plotutils/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/plotutils/default.nix b/pkgs/tools/graphics/plotutils/default.nix
index 6a7a6745c87c..1bbc76192b61 100644
--- a/pkgs/tools/graphics/plotutils/default.nix
+++ b/pkgs/tools/graphics/plotutils/default.nix
@@ -19,7 +19,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = "--enable-libplotter"; # required for pstoedit
 
-  doCheck = true;
+  # disable tests on i686 like ubuntu
+  # https://lists.gnu.org/archive/html/bug-plotutils/2016-04/msg00002.html
+  doCheck = if stdenv.isi686 then false else true;
 
   meta = {
     description = "Powerful C/C++ library for exporting 2D vector graphics";
