From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jimtcl: propagatedBuildInputs corrected
Date: Sat, 10 Sep 2016 19:46:05 +0000
Message-ID: <18492.patch.d747c49745ed@nixpkgs.nixlore.dev>
In-Reply-To: <18492@nixpkgs.nixlore.dev>
References: <18492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18492/commits/d747c49745ed4ccd737ffb86348a1ffc878febdd
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/jimtcl/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
index 4ac9b6479560..5452da6f2fe8 100644
--- a/pkgs/development/interpreters/jimtcl/default.nix
+++ b/pkgs/development/interpreters/jimtcl/default.nix
@@ -10,9 +10,8 @@ stdenv.mkDerivation {
     sha256 = "00ldal1w9ysyfmx28xdcaz81vaazr1fqixxb2abk438yfpp1i9hq";
   };
 
-  buildInputs = [
-    sqlite readline asciidoc SDL SDL_gfx
-  ];
+  buildInputs = [ asciidoc ];
+  propagatedBuildInputs = [ readline SDL SDL_gfx sqlite ];
 
   NIX_CFLAGS_COMPILE = [ "-I${SDL.dev}/include/SDL" ];
 
