From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atom: 0.187.0 -> 0.199.0
Date: Sun, 17 May 2015 22:01:43 +0000
Message-ID: <7879.patch.7f83bea7ba10@nixpkgs.nixlore.dev>
In-Reply-To: <7879@nixpkgs.nixlore.dev>
References: <7879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7879/commits/7f83bea7ba10bb4da76540a9321104543e4e2d33
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index a3cdbb6afb96..d3a39b071366 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -16,11 +16,11 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "atom-${version}";
-  version = "0.187.0";
+  version = "0.199.0";
 
   src = fetchurl {
     url = "https://github.com/atom/atom/releases/download/v${version}/atom-amd64.deb";
-    sha256 = "0s6173dg5m52zc8kqwlgjn113d84cskrv9v29fb0nrvwvkv2xzmw";
+    sha256 = "0jjbygg4426m6l0m1k6s94slvq54s5kzr9dkqg2b752081ajgia0";
     name = "${name}.deb";
   };
 
@@ -46,8 +46,8 @@ in stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "A hackable text editor for the 21st Century";
     homepage = https://atom.io/;
-    license = [ licenses.mit ];
-    maintainers = [ maintainers.offline ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ offline ];
     platforms = [ "x86_64-linux" ];
   };
 }
