From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.buildDunePackage: enable structuredAttrs, warn on redundant attrs
Date: Mon, 21 Dec 2026 14:41:42 +0000
Message-ID: <605566.patch.4aa375cf219b@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/4aa375cf219be890b93d963b72a0e2cde0b9fde6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/dune.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 18fb515b619b..e82c6f57edb2 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -43,7 +43,17 @@ lib.extendMkDerivation {
       {
         name = "ocaml${ocaml.version}-${pname}-${finalAttrs.version}";
 
-        strictDeps = true;
+        __structuredAttrs =
+          if attrs ? structuredAttrs then
+            warn "Explicitly setting `__structuredAttrs` for ocaml${ocaml.version}-${pname}-${finalAttrs.version} via buildDunePackage has no effect" true
+          else
+            true;
+
+        strictDeps =
+          if attrs ? strictDeps then
+            warn "Explicitly setting `strictDeps` for ocaml${ocaml.version}-${pname}-${finalAttrs.version} via buildDunePackage has no effect" true
+          else
+            true;
 
         # OCaml libraries, and the dependencies they propagate, are only needed
         # to build other packages. Unless the package chooses its outputs,
