From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/71] ocamlPackages.sawja: enable structuredAttrs, use tag
Date: Tue, 22 Dec 2026 14:04:48 +0000
Message-ID: <605990.patch.4acd9116e7da@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/4acd9116e7dae61f3f83cedc0d249f4a9bc91c75
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140448.5-FdxW0vvM_JXpO8mwPbbTA9WlnhTTjREIrBak0OgkA@z>

---
 pkgs/development/ocaml-modules/sawja/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/sawja/default.nix b/pkgs/development/ocaml-modules/sawja/default.nix
index 0d7409e747ea..07d87b9507ad 100644
--- a/pkgs/development/ocaml-modules/sawja/default.nix
+++ b/pkgs/development/ocaml-modules/sawja/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "javalib-team";
     repo = pname;
-    rev = version;
+    tag = version;
     hash = "sha256-G1W8/G0TEcldnFnH/NAb9a6ZSGGP2fWTM47lI8bBHnw=";
   };
 
@@ -47,6 +47,8 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = [ javalib ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library written in OCaml, relying on Javalib to provide a high level representation of Java bytecode programs";
     homepage = "https://github.com/javalib-team/sawja";
