From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gnuplot-ocaml: init at 0.5.3
Date: Mon, 25 Nov 2019 16:22:14 +0000
Message-ID: <74164.patch.e6e840536d29@nixpkgs.nixlore.dev>
In-Reply-To: <74164@nixpkgs.nixlore.dev>
References: <74164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74164/commits/e6e840536d290b3efdc2e693a0af0414a0dba128
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/gnuplot-ocaml/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/gnuplot-ocaml/default.nix

diff --git a/pkgs/development/ocaml-modules/gnuplot-ocaml/default.nix b/pkgs/development/ocaml-modules/gnuplot-ocaml/default.nix
new file mode 100644
index 000000000000..60800e40316e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gnuplot-ocaml/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, buildDunePackage, fetchFromBitbucket, gnuplot, core }:
+
+buildDunePackage rec {
+  pname = "gnuplot-ocaml";
+  version = "0.5.3";
+
+  src = fetchFromBitbucket {
+    owner  = "ogu";
+    repo   = pname;
+    rev    = "release-${version}";
+    sha256 = "00sn9g46pj8pfh7faiyxg3pfhq7w9knafyabjr464bh6qz5kiin3";
+  };
+
+  propagatedBuildInputs = [ core gnuplot ];
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p gnuplot
+    runHook postBuild
+  '';
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "Ocaml bindings to Gnuplot";
+    maintainers = [ maintainers.bcdarwin ];
+    license = licenses.lgpl21;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5639416b6798..3977e4152d04 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -295,6 +295,8 @@ let
 
     gmap = callPackage ../development/ocaml-modules/gmap { };
 
+    gnuplot-ocaml = callPackage ../development/ocaml-modules/gnuplot-ocaml { };
+
     herelib = callPackage ../development/ocaml-modules/herelib { };
 
     higlo = callPackage ../development/ocaml-modules/higlo { };
