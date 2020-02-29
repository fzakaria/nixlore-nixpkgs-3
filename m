From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] temporarily loosen platforms
Date: Sat, 29 Feb 2020 03:35:34 +0000
Message-ID: <81347.patch.57bdada86eec@nixpkgs.nixlore.dev>
In-Reply-To: <81347@nixpkgs.nixlore.dev>
References: <81347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81347/commits/57bdada86eec9bc7be1ec551b2d402c7e16ef74f
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wasilibc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index 088877b59620..dd18bf84dc8f 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   meta = {
     description = "WASI libc implementation for WebAssembly";
     homepage    = "https://wasi.dev";
-    platforms   = lib.platforms.wasi;
+    # platforms   = lib.platforms.wasi; TODO: include Darwin 64-bit
     maintainers = [ lib.maintainers.matthewbauer ];
   };
 }
