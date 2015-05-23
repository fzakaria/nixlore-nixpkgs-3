From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] neovim: libmsgpack: Update 0.5.9 -> 1.1.0
Date: Sat, 23 May 2015 18:17:31 +0000
Message-ID: <7956.patch.2ea4aaf9f9df@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956/commits/2ea4aaf9f9dfefa5b5f19c7d9338f8ad7af759f8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 477f9bc85694..ea16f490d0ad 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -14,13 +14,12 @@ stdenv.mkDerivation rec {
   };
 
   libmsgpack = stdenv.mkDerivation rec {
-    version = "0.5.9";
+    version = "1.1.0";
     name = "libmsgpack-${version}";
 
-    src = fetchgit {
-      rev = "ecf4b09acd29746829b6a02939db91dfdec635b4";
-      url = "https://github.com/msgpack/msgpack-c";
-      sha256 = "076ygqgxrc3vk2l20l8x2cgcv05py3am6mjjkknr418pf8yav2ww";
+    src = fetchurl {
+      url = "https://github.com/msgpack/msgpack-c/archive/cpp-${version}.tar.gz";
+      sha256 = "0a73dmhk0jhwcip1wkvz50cyxsi3alzm6ak187xdai0zdxcck6cd";
     };
 
     buildInputs = [ cmake ];
