From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix meta attribute
Date: Sat, 10 Mar 2018 12:50:58 +0000
Message-ID: <36752.patch.d0c5f987a70b@nixpkgs.nixlore.dev>
In-Reply-To: <36752@nixpkgs.nixlore.dev>
References: <36752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36752/commits/d0c5f987a70b23fef36da5e900c48468b2eda594
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glbinding/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glbinding/default.nix b/pkgs/development/libraries/glbinding/default.nix
index 21a5f1e82249..339e0d8d60b9 100644
--- a/pkgs/development/libraries/glbinding/default.nix
+++ b/pkgs/development/libraries/glbinding/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cmake libGLU xlibsWrapper ];
 
-  meta.description = with stdenv.lib; {
+  meta = with stdenv.lib; {
     homepage = https://github.com/cginternals/glbinding/;
     description = "A C++ binding for the OpenGL API, generated using the gl.xml specification";
     license = licenses.mit;
