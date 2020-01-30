From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] xcfun: build library as .so vs .a
Date: Thu, 30 Jan 2020 16:03:45 +0000
Message-ID: <78872.patch.144cbbd310e9@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/144cbbd310e9188442b35531130ef6a50d38974c
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xcfun/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xcfun/default.nix b/pkgs/development/libraries/xcfun/default.nix
index b44950b77a68..dd2058e5f678 100644
--- a/pkgs/development/libraries/xcfun/default.nix
+++ b/pkgs/development/libraries/xcfun/default.nix
@@ -26,11 +26,14 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DBUILD_TESTING=ON"
+    "-DBUILD_TESTING=1"
+    "-DBUILD_SHARED_LIBS=1"
   ];
 
   doCheck = true;
   checkPhase = ''
+    # set path for finding libxc.so for tests
+    export LD_LIBRARY_PATH=/build/source/build
     ctest --progress
   '';
 
