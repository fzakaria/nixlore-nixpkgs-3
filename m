From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.odep: init at 0.2.2
Date: Fri, 29 May 2026 19:58:47 +0000
Message-ID: <525689.patch.98c78f454cb4@nixpkgs.nixlore.dev>
In-Reply-To: <525689@nixpkgs.nixlore.dev>
References: <525689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525689/commits/98c78f454cb48a152200ea38c7de34b291e95330
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding odep, a dependency graphs generator for OCaml modules, libraries and packages.
---
 pkgs/by-name/od/odep/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/od/odep/package.nix

diff --git a/pkgs/by-name/od/odep/package.nix b/pkgs/by-name/od/odep/package.nix
new file mode 100644
index 000000000000..8ccaab793188
--- /dev/null
+++ b/pkgs/by-name/od/odep/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+}:
+ocamlPackages.buildDunePackage (finalAttrs: {
+  pname = "odep";
+  version = "0.2.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    tag = finalAttrs.version;
+    owner = "sim642";
+    repo = "odep";
+    hash = "sha256-1wpCiC6kC1dAFeez6ZZGKBKaDHBvh2tTXPQurmUHOyk=";
+  };
+
+  buildInputs = with ocamlPackages; [
+    bos
+    cmdliner
+    findlib
+    opam-state
+    parsexp
+    ppx_deriving
+    sexplib
+    ppx_sexp_conv
+    ppx_deriving_yojson
+  ];
+
+  meta = {
+    description = "Dependency graphs for OCaml modules, libraries and packages";
+    homepage = "https://github.com/sim642/odep";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GirardR1006 ];
+  };
+})
