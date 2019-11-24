From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.parmap: init at 1.0-rc11
Date: Sun, 24 Nov 2019 19:12:31 +0000
Message-ID: <74067.patch.5076a83076b7@nixpkgs.nixlore.dev>
In-Reply-To: <74067@nixpkgs.nixlore.dev>
References: <74067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74067/commits/5076a83076b7612ebf70d367640bbdb1393729d2
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/parmap/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/parmap/default.nix

diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
new file mode 100644
index 000000000000..5fa85941d36e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/parmap/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, ocaml, findlib, ocamlbuild, ocaml_oasis }:
+
+stdenv.mkDerivation rec {
+  pname = "parmap";
+  version = "1.0-rc11";
+
+  owner = "rdicosmo";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo   = pname;
+    rev    = version;
+    sha256 = "149i1sz9xr59707sfa75b94pjahk3v8ky7rfmdhzmj2myjwy1vy8";
+  };
+
+  buildInputs = [ ocaml findlib ocamlbuild ocaml_oasis ];
+
+  meta = with stdenv.lib; {
+    description = "Library for multicore parallel programming";
+    homepage = "http://${owner}.github.io/${pname}";
+    maintainers = [ maintainers.bcdarwin ];
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 20cd2965549f..c47df67457f2 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -486,6 +486,8 @@ let
       then callPackage ../development/ocaml-modules/num {}
       else null;
 
+    parmap = callPackage ../development/ocaml-modules/parmap { };
+
     comparelib = callPackage ../development/ocaml-modules/comparelib { };
 
     core_extended_p4 = callPackage ../development/ocaml-modules/core_extended { };
