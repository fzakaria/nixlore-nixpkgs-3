From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] comby: init at 0.12.1
Date: Thu, 02 Jan 2020 16:28:05 +0000
Message-ID: <76828.patch.6919a41d5e0a@nixpkgs.nixlore.dev>
In-Reply-To: <76828@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828/commits/6919a41d5e0ae202549e13d96fe2c673a4ea149e
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/ocaml/comby/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  6 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/comby/default.nix

diff --git a/pkgs/development/tools/ocaml/comby/default.nix b/pkgs/development/tools/ocaml/comby/default.nix
new file mode 100644
index 000000000000..bf794f6766f0
--- /dev/null
+++ b/pkgs/development/tools/ocaml/comby/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildDunePackage
+, fetchFromGitHub
+, ocaml
+, pkg-config
+, pcre
+, bisect_ppx
+, camlzip
+, core
+, hack_parallel
+, ocaml_lwt
+, mparser
+, opium
+, patdiff
+, ppx_deriving_yojson
+, ppx_here
+, ppx_let
+, ppx_sexp_conv
+, ppx_sexp_message
+, ppx_tools_versioned
+}:
+
+buildDunePackage rec {
+  pname = "comby";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "comby-tools";
+    repo = pname;
+    rev = version;
+    sha256 = "15pyfal1y4djhq616s05f03ifwsh6l9l0wmh34jhhyks7zafvq3r";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    pcre
+    bisect_ppx
+    camlzip
+    core
+    hack_parallel
+    ocaml_lwt
+    mparser
+    opium
+    patdiff
+    ppx_deriving_yojson
+    ppx_here
+    ppx_let
+    ppx_sexp_conv
+    ppx_sexp_message
+    ppx_tools_versioned
+  ];
+
+  meta = with lib; {
+    description = "A tool for structural code search and replace that supports ~every language";
+    homepage = "https://github.com/comby-tools/comby";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ filalex77 ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 93935a7d6906..ce6fc9962143 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -166,6 +166,12 @@ let
 
     cohttp-mirage = callPackage ../development/ocaml-modules/cohttp/mirage.nix { };
 
+    comby = callPackage ../development/tools/ocaml/comby { };
+
+    conduit_p4 = callPackage ../development/ocaml-modules/conduit/0.10.0.nix {
+       lwt = lwt2;
+    };
+
     conduit = callPackage ../development/ocaml-modules/conduit { };
 
     conduit-async = callPackage ../development/ocaml-modules/conduit/async.nix { };
