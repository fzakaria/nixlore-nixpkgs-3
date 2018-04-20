From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eff: use fetchFromGitHub
Date: Fri, 20 Apr 2018 15:58:30 +0000
Message-ID: <39264.patch.23e260701016@nixpkgs.nixlore.dev>
In-Reply-To: <39264@nixpkgs.nixlore.dev>
References: <39264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39264/commits/23e260701016bb0665446e74fc47f4dec40ddd44
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/eff/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/eff/default.nix b/pkgs/development/interpreters/eff/default.nix
index 28b75fbfd6f0..258aebe81727 100644
--- a/pkgs/development/interpreters/eff/default.nix
+++ b/pkgs/development/interpreters/eff/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, which, ocamlPackages }:
+{ stdenv, fetchFromGitHub, which, ocamlPackages }:
 
 let version = "5.0"; in
 
@@ -6,8 +6,10 @@ stdenv.mkDerivation {
 
   name = "eff-${version}";
 
-  src = fetchzip {
-    url = "https://github.com/matijapretnar/eff/archive/v${version}.tar.gz";
+  src = fetchFromGitHub {
+    owner = "matijapretnar";
+    repo = "eff";
+    rev = "v${version}";
     sha256 = "1fslfj5d7fhj3f7kh558b8mk5wllwyq4rnhfkyd96fpy144sdcka";
   };
 
