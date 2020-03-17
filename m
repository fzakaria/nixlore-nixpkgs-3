From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyperrogue: 11.2d -> 11.3a
Date: Tue, 17 Mar 2020 18:21:30 +0000
Message-ID: <82798.patch.34df98003215@nixpkgs.nixlore.dev>
In-Reply-To: <82798@nixpkgs.nixlore.dev>
References: <82798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82798/commits/34df98003215403e25f17102f65e93ebf2c0d551
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hyperrogue/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
index 09ecd4279e44..25f4f0411ee5 100644
--- a/pkgs/games/hyperrogue/default.nix
+++ b/pkgs/games/hyperrogue/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hyperrogue";
-  version = "11.2d";
+  version = "11.3a";
 
   src = fetchFromGitHub {
     owner = "zenorogue";
     repo = "hyperrogue";
-    rev = stdenv.lib.strings.stringAsChars (x: if x == "." then "" else x) "v${version}";
-    sha256 = "0aj4xy5xjdj32l5mk8796ldh9d7h8rx35kgc1vr7acb4fhpppb0f";
+    rev = stdenv.lib.strings.stringAsChars (x: if x == "." then "" else x) "${version}";
+    sha256 = "0asx70v1ywzxqqc7raq46f0glkq781kdrl6zf69pp402c6hlxzk4";
   };
 
   CPPFLAGS = "-I${SDL.dev}/include/SDL";
