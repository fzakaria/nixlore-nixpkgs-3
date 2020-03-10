From: "Kye W. Shi" <shi.kye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.jupyter: init at f886e34
Date: Tue, 10 Mar 2020 00:19:16 +0000
Message-ID: <82203.patch.19a2e5ab5b74@nixpkgs.nixlore.dev>
In-Reply-To: <82203@nixpkgs.nixlore.dev>
References: <82203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203/commits/19a2e5ab5b74c1c4767cf38defb3fa093f059d3d
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/jupyter/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/jupyter/default.nix

diff --git a/pkgs/development/ocaml-modules/jupyter/default.nix b/pkgs/development/ocaml-modules/jupyter/default.nix
new file mode 100644
index 000000000000..b210654929bc
--- /dev/null
+++ b/pkgs/development/ocaml-modules/jupyter/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  base,
+  uuidm,
+  base64,
+  ocaml_lwt,
+  lwt_ppx,
+  logs,
+  stdint,
+  zmq,
+  zmq-lwt,
+  yojson,
+  ppx_deriving_yojson,
+  cryptokit,
+  opam,
+}:
+
+buildDunePackage rec {
+  pname = "jupyter";
+  version = "f886e34f3a456b2d1ed3990e30f3783d1fbf7b99";
+
+  minimumOCamlVersion = "4.04";
+
+  src = fetchFromGitHub {
+    owner  = "akabe";
+    repo   = "ocaml-jupyter";
+    rev = version;
+    sha256 = "13x079g2fqqmz4hw64qxvy3jwmysg26lis9svmhvq14ydn65din1";
+  };
+
+  buildInputs = [
+    base
+    uuidm
+    base64
+    ocaml_lwt
+    lwt_ppx
+    logs
+    stdint
+    zmq
+    zmq-lwt
+    yojson
+    ppx_deriving_yojson
+    cryptokit
+    opam
+  ];
+
+  meta = {
+    homepage = https://github.com/akabe/ocaml-jupyter;
+    description = "An OCaml kernel for Jupyter (IPython) notebook";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kwshi ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 002e3bebbb2c..58cf56522e91 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -421,6 +421,8 @@ let
 
     jsonm = callPackage ../development/ocaml-modules/jsonm { };
 
+    jupyter = callPackage ../development/ocaml-modules/jupyter { };
+
     kafka = callPackage ../development/ocaml-modules/kafka { };
 
     ke = callPackage ../development/ocaml-modules/ke { };
