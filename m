From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] ocamlPackages.buildDunePackage: enable structuredAttrs, warn on redundant attrs
Date: Mon, 21 Dec 2026 14:41:42 +0000
Message-ID: <605566.patch.d48ab9073af2@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/d48ab9073af2d91274e365d35ec9defd603dacc0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144142.e6cOQTpYCB1bsyJ3LZDCgDPPieARVSidfUyQvN4y7jk@z>

---
 pkgs/build-support/ocaml/dune.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 18fb515b619b..23d690432943 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -43,7 +43,17 @@ lib.extendMkDerivation {
       {
         name = "ocaml${ocaml.version}-${pname}-${finalAttrs.version}";
 
-        strictDeps = true;
+        __structuredAttrs =
+          if args ? structuredAttrs then
+            lib.warn "Explicitly setting `__structuredAttrs` for ocaml${ocaml.version}-${pname}-${finalAttrs.version} via buildDunePackage has no effect" true
+          else
+            true;
+
+        strictDeps =
+          if args ? strictDeps then
+            lib.warn "Explicitly setting `strictDeps` for ocaml${ocaml.version}-${pname}-${finalAttrs.version} via buildDunePackage has no effect" true
+          else
+            true;
 
         # OCaml libraries, and the dependencies they propagate, are only needed
         # to build other packages. Unless the package chooses its outputs,
