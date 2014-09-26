From: "Attila Sztupak" <attila.sztupak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimageio: using tagged version as src url instead of (moving) branch
Date: Fri, 26 Sep 2014 13:13:52 +0000
Message-ID: <4281.patch.4a9f541a8612@nixpkgs.nixlore.dev>
In-Reply-To: <4281@nixpkgs.nixlore.dev>
References: <4281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4281/commits/4a9f541a861240aa7e4b50d5a636810dcd26f5ab
X-GitHub-Login: sztupi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/openimageio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/openimageio/default.nix b/pkgs/applications/graphics/openimageio/default.nix
index ef88ec60411d..f6d7c25b196d 100644
--- a/pkgs/applications/graphics/openimageio/default.nix
+++ b/pkgs/applications/graphics/openimageio/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   name = "oiio-${version}";
-  version = "1.4";
+  version = "1.4.13";
 
   src = fetchurl {
-    url = "https://github.com/OpenImageIO/oiio/archive/RB-${version}.zip";
-    sha256 = "0ldj3hwpz363l1zyzf6c62wc5d2cpbiszlpjvv5w6rrsx2ddbbn1";
+    url = "https://github.com/OpenImageIO/oiio/archive/Release-${version}.zip";
+    sha256 = "1idscm2qqdjgv362l7xk9v162axji7hqh7xdnd3i0wcxwjpgygca";
   };
 
   buildInputs = [
