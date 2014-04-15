From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] Remove libfaketime from propagatedUserEnvPkgs and propagatedNativeBuildInputs.
Date: Tue, 15 Apr 2014 14:02:26 +0000
Message-ID: <2281.patch.64ef7aaf03cf@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/64ef7aaf03cfbd77ed4ff5de0593766e918179dc
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 6289189ed52e..aa9b3fbc14aa 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -64,7 +64,6 @@ let
       needsPax = result.isLinux && !skipPaxMarking;
 
       propagatedUserEnvPkgs = [gcc] ++
-        lib.optionals (libfaketime != null) [libfaketime] ++
         lib.filter lib.isDerivation initialPath;
     }
 
@@ -122,8 +121,7 @@ let
               # Inputs built by the usual native compiler.
               nativeBuildInputs = nativeBuildInputs ++ lib.optionals (crossConfig == null) (buildInputs ++ extraBuildInputs) ++ lib.optionals (libfaketime != null) [libfaketime];
               propagatedNativeBuildInputs = propagatedNativeBuildInputs ++
-                lib.optionals (crossConfig == null) propagatedBuildInputs ++
-                lib.optionals (libfaketime != null) [libfaketime];
+                lib.optionals (crossConfig == null) propagatedBuildInputs;
           }))) (
           {
             # The meta attribute is passed in the resulting attribute set,
