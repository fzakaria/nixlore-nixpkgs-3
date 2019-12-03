From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mint: 0.6.0 -> 0.7.0
Date: Tue, 03 Dec 2019 16:01:59 +0000
Message-ID: <74921.patch.9eba4f758751@nixpkgs.nixlore.dev>
In-Reply-To: <74921@nixpkgs.nixlore.dev>
References: <74921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74921/commits/9eba4f75875186402108c432d241a0499b3e6042
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mint/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
index d9aba18c95a9..614e73343d87 100644
--- a/pkgs/development/compilers/mint/default.nix
+++ b/pkgs/development/compilers/mint/default.nix
@@ -1,13 +1,14 @@
 { lib, fetchFromGitHub, crystal, openssl_1_0_2 }:
 
 crystal.buildCrystalPackage rec {
-  version = "0.6.0";
+  version = "0.7.0";
   pname = "mint";
+
   src = fetchFromGitHub {
     owner = "mint-lang";
-    repo = "mint";
+    repo = pname;
     rev = version;
-    sha256 = "1fq2530m96wlxz2qlgvjjsiid6qygbmywiy203dlsr81czzpvkrh";
+    sha256 = "146x8qxav6q7396cgh8f1wi2v3w29iqimnas36fkdvg0sm7qh68d";
   };
 
   buildInputs = [ openssl_1_0_2 ];
@@ -23,5 +24,6 @@ crystal.buildCrystalPackage rec {
     homepage = "https://mint-lang.com/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ manveru filalex77 ];
+    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
   };
 }
