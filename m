From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luminance-hdr: Add hrdinka to maintainers
Date: Thu, 10 Jul 2014 11:30:49 +0000
Message-ID: <3229.patch.2e7346fce25a@nixpkgs.nixlore.dev>
In-Reply-To: <3229@nixpkgs.nixlore.dev>
References: <3229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3229/commits/2e7346fce25a2032fb9a4648cdf0f428944cdf19
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/luminance-hdr/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/luminance-hdr/default.nix b/pkgs/applications/graphics/luminance-hdr/default.nix
index e8a9f3e65f45..c22ed3638559 100644
--- a/pkgs/applications/graphics/luminance-hdr/default.nix
+++ b/pkgs/applications/graphics/luminance-hdr/default.nix
@@ -16,10 +16,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkgconfig ];
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://qtpfsgui.sourceforge.net/;
     description = "A complete open source solution for HDR photography";
     license = "GPLv2";
     platforms = with stdenv.lib.platforms; linux;
+    maintainers = [ maintainers.hrdinka ];
   };
 }
