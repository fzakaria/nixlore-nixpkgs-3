From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] use for cross-compilation
Date: Sun, 11 Nov 2018 18:33:27 +0000
Message-ID: <50246.patch.d76ec523bb78@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246/commits/d76ec523bb78af1f4c651025b27b6e9152c10662
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/libredirect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index 389abec982e0..0c24dbeb2070 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
   unpackPhase = "cp ${./libredirect.c} libredirect.c";
 
   buildPhase = ''
-    cc -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl
+    $CC -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl
   '';
 
   installPhase = "mkdir -p $out/lib; cp libredirect.so $out/lib";
