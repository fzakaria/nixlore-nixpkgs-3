From: "Trevor Riles" <trevor.riles@code42.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] updated rebar to latest build and added darwin to supported platforms
Date: Thu, 10 Jul 2014 17:36:39 +0000
Message-ID: <3234.patch.153ce2a5473a@nixpkgs.nixlore.dev>
In-Reply-To: <3234@nixpkgs.nixlore.dev>
References: <3234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3234/commits/153ce2a5473a56ef1317d101ba59f0c126b307b5
X-GitHub-Login: trevorriles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/rebar/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar/default.nix b/pkgs/development/tools/build-managers/rebar/default.nix
index b57c4c263f56..b447e62f0650 100644
--- a/pkgs/development/tools/build-managers/rebar/default.nix
+++ b/pkgs/development/tools/build-managers/rebar/default.nix
@@ -2,14 +2,14 @@
 
 
 let
-  version = "2.3.0";
+  version = "2.5.0";
 in
 stdenv.mkDerivation {
   name = "rebar-${version}";
 
   src = fetchurl {
     url = "https://github.com/rebar/rebar/archive/${version}.tar.gz";
-    sha256 = "0g23ib96lalpmynx39fprlw08ivgyb7i6c6a8jvgqwr9jmd0nj06";
+    sha256 = "1gnc8l997ys13glknl4r7hxfvgis8axn89sms8bn1ijrgx6gm1fm";
   };
 
   buildInputs = [ erlang ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
       variety of locations (git, hg, etc).
       '';
 
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
     maintainers = [ stdenv.lib.maintainers.the-kenny ];
   };
 }
