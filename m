From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scopes: update, remove applied patches
Date: Thu, 09 May 2019 20:20:28 +0000
Message-ID: <61209.patch.4390d7a8a36f@nixpkgs.nixlore.dev>
In-Reply-To: <61209@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209/commits/4390d7a8a36fe9358163f28acee8a517e47970ee
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scopes/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
index 85278d45d8a4..78b1fa4cb7b7 100644
--- a/pkgs/development/compilers/scopes/default.nix
+++ b/pkgs/development/compilers/scopes/default.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation rec {
   src = fetchFromBitbucket {
     owner = "duangle";
     repo = "scopes";
-    rev = "3c5fd78";
-    sha256 = "1im9lm0j4j4d797mwn97zfsfh91rls1arw52filzdi3wlq4zgxfi";
+    rev = "6f44049";
+    sha256 = "1dhvfyj2clkqj1mw83dfzwiqmarfsaj20znrrq6rl15882xw3y2r";
   };
 
   nativeBuildInputs = [ genie spirv-tools spirv-cross ];
@@ -27,14 +27,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ llvm clang-unwrapped ];
 
   patches = [
-    (fetchpatch {
-      url = https://bitbucket.org/jacereda/scopes/commits/8fc13cdd237565fccc0a6c73edbefbf634ffd555/raw;
-      sha256 = "0g3qsgjcilcr41x0rliccrbimric2pffax85vc46acs4sz4k51ci";
-    })
-    (fetchpatch {
-      url = https://bitbucket.org/jacereda/scopes/commits/8b05b40e2f2fbf0a670eb40028f71d47da720fe2/raw;
-      sha256 = "0x2chlw3z5i0mrd85qbmbbhclh9j7xhy55a0igrzvhmcyx2yaqd8";
-    })
     (substituteAll {
       name = "nixpkgs-patches.patch";
       src = fetchpatch {
