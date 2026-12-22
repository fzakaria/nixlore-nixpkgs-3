From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/71] ocamlPackages.num: enable structuredAttrs, use finalAttrs, refactor env
Date: Tue, 22 Dec 2026 14:04:35 +0000
Message-ID: <605990.patch.3fc04556e99c@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/3fc04556e99cb746f121b8a6fe498cffb2e0d246
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/num/default.nix | 81 ++++++++++---------
 1 file changed, 41 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/ocaml-modules/num/default.nix b/pkgs/development/ocaml-modules/num/default.nix
index 7833b03b8f1a..65e7bc1e6078 100644
--- a/pkgs/development/ocaml-modules/num/default.nix
+++ b/pkgs/development/ocaml-modules/num/default.nix
@@ -7,43 +7,44 @@
   withStatic ? false,
 }:
 
-stdenv.mkDerivation (
-  rec {
-    version = "1.6";
-    pname = "ocaml${ocaml.version}-num";
-    src = fetchFromGitHub {
-      owner = "ocaml";
-      repo = "num";
-      tag = "v${version}";
-      hash = "sha256-JWn0WBsbKpiUlxRDaXmwXVbL2WhqQIDrXiZk1aXeEtQ=";
-    };
-
-    patches = lib.optional withStatic ./enable-static.patch;
-
-    postPatch = ''
-      substituteInPlace num.opam --replace-fail '1.7~dev' "${version}"
-      substituteInPlace src/Makefile --replace-fail "cp META.num META" "mv META.num META"
-    '';
-
-    nativeBuildInputs = [
-      ocaml
-      findlib
-    ];
-
-    strictDeps = true;
-
-    createFindlibDestdir = true;
-
-    installTargets = "findlib-install";
-
-    meta = {
-      description = "Legacy Num library for arbitrary-precision integer and rational arithmetic";
-      license = lib.licenses.lgpl21;
-      inherit (ocaml.meta) platforms;
-      inherit (src.meta) homepage;
-    };
-  }
-  // (lib.optionalAttrs (lib.versions.majorMinor ocaml.version == "4.06") {
-    env.NIX_CFLAGS_COMPILE = "-fcommon";
-  })
-)
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.6";
+  pname = "ocaml${ocaml.version}-num";
+  src = fetchFromGitHub {
+    owner = "ocaml";
+    repo = "num";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JWn0WBsbKpiUlxRDaXmwXVbL2WhqQIDrXiZk1aXeEtQ=";
+  };
+
+  patches = lib.optional withStatic ./enable-static.patch;
+
+  postPatch = ''
+    substituteInPlace num.opam --replace-fail '1.7~dev' "${finalAttrs.version}"
+    substituteInPlace src/Makefile --replace-fail "cp META.num META" "mv META.num META"
+  '';
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+  ];
+
+  strictDeps = true;
+
+  env = lib.optionalAttrs (lib.versions.majorMinor ocaml.version == "4.06") {
+    NIX_CFLAGS_COMPILE = "-fcommon";
+  };
+
+  createFindlibDestdir = true;
+
+  installTargets = "findlib-install";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Legacy Num library for arbitrary-precision integer and rational arithmetic";
+    license = lib.licenses.lgpl21;
+    inherit (ocaml.meta) platforms;
+    inherit (finalAttrs.src.meta) homepage;
+  };
+})
