From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.44-unstable-2026-12-07 -> 0.0.44-unstable-2026-12-17
Date: Fri, 18 Dec 2026 11:10:42 +0000
Message-ID: <604159.patch.735cd09be41f@nixpkgs.nixlore.dev>
In-Reply-To: <604159@nixpkgs.nixlore.dev>
References: <604159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604159/commits/735cd09be41fd677bf5bf98fdc5f7c3bf3ed3007
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 5f3fa8464bc6..417d4dc793d3 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -49,19 +49,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpcs3";
-  version = "0.0.44-unstable-2026-12-07";
+  version = "0.0.44-unstable-2026-12-17";
 
   src = fetchFromGitHub {
     owner = "RPCS3";
     repo = "rpcs3";
-    rev = "22cd02d67cdbf9ad204a6b89f90e83d2dd4d0594";
+    rev = "253dc1f6cf3abf9269ea14320e115e5a4e3a852f";
     postCheckout = ''
       cd $out/3rdparty
       git submodule update --init \
         fusion/fusion asmjit/asmjit yaml-cpp/yaml-cpp SoundTouch/soundtouch stblib/stb \
         feralinteractive/feralinteractive wolfssl/wolfssl
     '';
-    hash = "sha256-RPViX3Ve0TKgG7fE1RXCJRSFQj3pJUBglUChrY3FIeU=";
+    hash = "sha256-JfeWwUCAOy7bwca3BWiI4b2W4+/CHPO0lmWHwlro8VI=";
   };
 
   passthru.updateScript = nix-update-script {
