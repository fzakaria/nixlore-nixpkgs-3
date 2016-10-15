From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] baudline: use fetchOneOf
Date: Sat, 15 Oct 2016 16:05:31 +0000
Message-ID: <19582.patch.fc15735d46dc@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582/commits/fc15735d46dc4a3e67c6b15643b49b3521f447eb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/baudline/default.nix | 25 +++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/baudline/default.nix b/pkgs/applications/audio/baudline/default.nix
index e3cef30ccdaa..13127b7aea8a 100644
--- a/pkgs/applications/audio/baudline/default.nix
+++ b/pkgs/applications/audio/baudline/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libXmu, libXt, libX11, libXext, libXxf86vm, jack
+{ stdenv, fetchOneOf, libXmu, libXt, libX11, libXext, libXxf86vm, jack
 , makeWrapper
 }:
 
@@ -10,19 +10,16 @@ stdenv.mkDerivation rec {
   name = "baudline-${version}";
   version = "1.08";
 
-  src =
-    if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://www.baudline.com/baudline_${version}_linux_x86_64.tar.gz";
-        sha256 = "09fn0046i69in1jpizkzbaq5ggij0mpflcsparyskm3wh71mbzvr";
-      }
-    else if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://www.baudline.com/baudline_${version}_linux_i686.tar.gz";
-        sha256 = "1waip5pmcf5ffcfvn8lf1rvsaq2ab66imrbfqs777scz7k8fhhjb";
-      }
-    else
-      throw "baudline isn't supported (yet?) on ${stdenv.system}";
+  src = fetchOneOf stdenv.system {
+    "x86_64-linux" = {
+      url = "http://www.baudline.com/baudline_${version}_linux_x86_64.tar.gz";
+      sha256 = "09fn0046i69in1jpizkzbaq5ggij0mpflcsparyskm3wh71mbzvr";
+    };
+    "i686-linux" = {
+      url = "http://www.baudline.com/baudline_${version}_linux_i686.tar.gz";
+      sha256 = "1waip5pmcf5ffcfvn8lf1rvsaq2ab66imrbfqs777scz7k8fhhjb";
+    };
+  };
 
   buildInputs = [ makeWrapper ];
 
