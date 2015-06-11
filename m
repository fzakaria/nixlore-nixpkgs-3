From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Added uuidm package
Date: Thu, 11 Jun 2015 17:33:15 +0000
Message-ID: <8292.patch.0c585c2fa927@nixpkgs.nixlore.dev>
In-Reply-To: <8292@nixpkgs.nixlore.dev>
References: <8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8292/commits/0c585c2fa9276c904fbbf4001b1611bc8313984d
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/uuidm/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/uuidm/default.nix

diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
new file mode 100644
index 000000000000..9034f819eedf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/uuidm/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, ocaml, findlib}:
+
+let
+  version = "0.9.5";
+in 
+ 
+stdenv.mkDerivation {
+  name = "uuidm-${version}"; 
+  src = fetchurl {
+    url = " http://erratique.ch/software/uuidm/releases/uuidm-${version}.tbz";
+    sha256 = "03bgxs119bphv9ggg97nsl5m61s43ixgby05hhggv16iadx9zndm";
+  };
+
+  unpackCmd = "tar -xf $curSrc";
+
+  buildInputs = [ocaml findlib];
+
+  configurePhase = "ocaml setup.ml -configure --destdir $prefix";
+  buildPhase = "ocaml setup.ml -build";
+  installPhase = "ocaml setup.ml -install";
+
+  createFindlibDestdir = true;
+
+  meta = with stdenv.lib; {
+    description = "Uuidm is an OCaml module implementing 128 bits universally unique identifiers version 3, 5 (name based with MD5, SHA-1 hashing) and 4 (random based) according to RFC 4122.";
+    homepage = http://erratique.ch/software/uuidm;
+    license = licenses.bsd3;
+    platforms = ocaml.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69fa04659852..f55b1b9de874 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4490,6 +4490,8 @@ let
 
     utop = callPackage ../development/tools/ocaml/utop { };
 
+    uuidm = callPackage ../development/ocaml-modules/uuidm { };
+
     sawja = callPackage ../development/ocaml-modules/sawja { };
 
     uucd = callPackage ../development/ocaml-modules/uucd { };
