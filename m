From: "Benjamin Andresen" <b@lambda.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clj-kondo: 2020.04.05 -> 2020.06.12
Date: Sat, 02 May 2020 14:38:45 +0000
Message-ID: <86592.patch.b81aca5381ce@nixpkgs.nixlore.dev>
In-Reply-To: <86592@nixpkgs.nixlore.dev>
References: <86592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86592/commits/b81aca5381ce46f6cde9ab7cec849dcaca16e4d3
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clj-kondo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/clj-kondo/default.nix b/pkgs/development/tools/clj-kondo/default.nix
index b809d550097e..2d7b0bbe695c 100644
--- a/pkgs/development/tools/clj-kondo/default.nix
+++ b/pkgs/development/tools/clj-kondo/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec{
   pname = "clj-kondo";
-  version = "2020.04.05";
+  version = "2020.06.12";
 
   reflectionJson = fetchurl {
     name = "reflection.json";
@@ -12,12 +12,12 @@ stdenv.mkDerivation rec{
 
   src = fetchurl {
     url = "https://github.com/borkdude/${pname}/releases/download/v${version}/${pname}-${version}-standalone.jar";
-    sha256 = "0k9samcqkpkdgzbzr2bpixf75987lsabh97101v1fg12qvjhf187";
+    sha256 = "17c5vkz9bl5zmqqrgvji577bl6vn7miakj595j2yz1zpkbm79zvs";
   };
 
   dontUnpack = true;
 
-  buildInputs = [ graalvm8 ];
+  nativeBuildInputs = [ graalvm8 ];
 
   buildPhase = ''
     native-image  \
