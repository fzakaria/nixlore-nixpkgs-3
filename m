From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ocaml-cow: init at 2.2.0
Date: Sat, 18 Feb 2017 22:01:43 +0000
Message-ID: <22967.patch.0bf2c8ce6f23@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967/commits/0bf2c8ce6f23cb1ddc96a5b7c1f274e023b21d8f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/cow/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cow/default.nix

diff --git a/pkgs/development/ocaml-modules/cow/default.nix b/pkgs/development/ocaml-modules/cow/default.nix
new file mode 100644
index 000000000000..052c021881e6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cow/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, ocaml, findlib
+, ocamlbuild, topkg, opam
+, uri, xmlm, omd, ezjsonm }:
+
+stdenv.mkDerivation rec {
+  version = "2.2.0";
+  name = "ocaml-cow-${version}";
+
+  src = fetchFromGitHub {
+    owner  = "mirage";
+    repo   = "ocaml-cow";
+    rev    = "v${version}";
+    sha256 = "0snhabg7rfrrcq2ksr3qghiawd61cw3y4kp6rl7vs87j4cnk3kr2";
+  };
+
+  createFindlibDestdir = true;
+
+  buildInputs = [ ocaml opam ocamlbuild findlib topkg uri xmlm omd ezjsonm ];
+  propagatedBuildInputs = [];
+
+  inherit (topkg) buildPhase installPhase;
+
+  meta = with stdenv.lib; {
+    description = "Caml on the Web";
+    longDescription = ''
+      Caml on the Web (COW) is a set of parsers and syntax extensions to let you manipulate HTML, CSS, XML, JSON and Markdown directly from OCaml code.
+    '';
+    license = licenses.isc;
+    maintainers = [ maintainers.sternenseemann ];
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 33019c873a61..e3632a33816b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -120,6 +120,8 @@ let
        lwt = ocaml_lwt;
     };
 
+    cow = callPackage ../development/ocaml-modules/cow { };
+
     biniou = callPackage ../development/ocaml-modules/biniou { };
 
     bin_prot_p4 = callPackage ../development/ocaml-modules/bin_prot { };
