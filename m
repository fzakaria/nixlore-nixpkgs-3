From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-fontconfig: init at 20131103
Date: Sat, 19 Sep 2015 16:29:18 +0000
Message-ID: <9944.patch.2fe151a8d86c@nixpkgs.nixlore.dev>
In-Reply-To: <9944@nixpkgs.nixlore.dev>
References: <9944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9944/commits/2fe151a8d86c5d736fe769a60c374b4aaee730dd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/fontconfig/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/fontconfig/default.nix

diff --git a/pkgs/development/ocaml-modules/fontconfig/default.nix b/pkgs/development/ocaml-modules/fontconfig/default.nix
new file mode 100644
index 000000000000..65311683d0c0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/fontconfig/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchFromGitHub, pkgconfig, fontconfig, ocaml }:
+
+stdenv.mkDerivation {
+  name = "ocaml-fontconfig-20131103";
+  src = fetchFromGitHub {
+    owner = "flh";
+    repo = "ocaml-fontconfig";
+    rev = "42daf1697ffcee9c89ee4be3103b6427f7a7b7e5";
+    sha256 = "1fw6bzydmnyh2g4x35mcbg0hypnxqhynivk4nakcsx7prr8zr3yh";
+  };
+
+  buildInputs = [ ocaml pkgconfig fontconfig ];
+  makeFlags = "OCAML_STDLIB_DIR=$(out)/lib/ocaml/${stdenv.lib.getVersion ocaml}/site-lib/ OCAML_HAVE_OCAMLOPT=yes";
+
+  meta = {
+    description = "Fontconfig bindings for OCaml";
+    license = stdenv.lib.licenses.gpl2Plus;
+    platforms = ocaml.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d35555e19953..e81e28478b1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4369,6 +4369,10 @@ let
 
     fix = callPackage ../development/ocaml-modules/fix { };
 
+    fontconfig = callPackage ../development/ocaml-modules/fontconfig {
+      inherit (pkgs) fontconfig;
+    };
+
     functory = callPackage ../development/ocaml-modules/functory { };
 
     herelib = callPackage ../development/ocaml-modules/herelib { };
