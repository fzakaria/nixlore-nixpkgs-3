From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plotutils: disable i686 tests
Date: Mon, 22 Aug 2016 12:16:23 +0000
Message-ID: <17910.patch.fd6a4d23c993@nixpkgs.nixlore.dev>
In-Reply-To: <17910@nixpkgs.nixlore.dev>
References: <17910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17910/commits/fd6a4d23c993f22dff434233ec50db98c6eaf8ed
X-GitHub-Login: womfoo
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
