From: "Benjamin Hougland" <benjamin.hougland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] babashka: fix end point on description
Date: Mon, 30 Mar 2020 13:33:28 +0000
Message-ID: <83776.patch.43870cccb997@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776/commits/43870cccb99797003d07a5acbe3e4c6ae21d3172
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/babashka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
index 88dd9df28431..14b4b8be4fbe 100644
--- a/pkgs/tools/misc/babashka/default.nix
+++ b/pkgs/tools/misc/babashka/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, graalvm8, fetchurl }:
+{ stdenv, fetchcurl, lib, graalvm8 }:
 
 stdenv.mkDerivation rec{
   pname = "babashka";
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec{
   '';
 
   meta = with lib; {
-    description = "A Clojure babushka for the grey areas of Bash.";
+    description = "A Clojure babushka for the grey areas of Bash";
     homepage = https://github.com/borkdude/babashka;
     license = licenses.epl10;
     platforms = graalvm8.meta.platforms;
