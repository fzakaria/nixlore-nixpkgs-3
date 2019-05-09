From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scopes: update to latest master, avoid tons of warnings on darwin
Date: Thu, 09 May 2019 20:20:29 +0000
Message-ID: <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
In-Reply-To: <61209@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209/commits/4c01df68b63092c655539d1642d90043ce8c9249
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scopes/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
index 78b1fa4cb7b7..929300c6ceb3 100644
--- a/pkgs/development/compilers/scopes/default.nix
+++ b/pkgs/development/compilers/scopes/default.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "scopes";
-  version = "unstable-2019-05-09";
+  version = "unstable-2019-06-13";
 
   src = fetchFromBitbucket {
     owner = "duangle";
     repo = "scopes";
-    rev = "6f44049";
-    sha256 = "1dhvfyj2clkqj1mw83dfzwiqmarfsaj20znrrq6rl15882xw3y2r";
+    rev = "bd29af1";
+    sha256 = "0czhww3mpznapqv9y2sy3ilfzd7q9580scmlvdjz357fkvyr4pra";
   };
 
   nativeBuildInputs = [ genie spirv-tools spirv-cross ];
@@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
       };
       inherit clang llvm clangh libch;
     })
+    (fetchpatch {
+        url = https://bitbucket.org/jacereda/scopes/commits/94d8f2ac1f6c3415d6ae4e319cf7ea91378e25ee/raw;
+        sha256 = "1ikimqz52ndf5gvby3s20z6ljvjg7cqz0f342cccwq16l3lyxnk5";
+    })
   ];
 
   makefile = "Makefile";
