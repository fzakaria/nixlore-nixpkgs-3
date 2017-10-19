From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libabc: add new libabc package
Date: Thu, 19 Oct 2017 06:08:48 +0000
Message-ID: <30566.patch.265936708c93@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566/commits/265936708c93e2b9383c08db3d5b99506ed7b51e
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing abc-verifier installs only the binary; this parallel package
installs the library under the name that matches the existing
conventions for library/package name association.
---
 .../applications/science/logic/abc/libabc.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/science/logic/abc/libabc.nix

diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
new file mode 100644
index 000000000000..148164eec2e9
--- /dev/null
+++ b/pkgs/applications/science/logic/abc/libabc.nix
@@ -0,0 +1,41 @@
+{ fetchhg, stdenv, pkgs }:
+
+stdenv.mkDerivation rec {
+
+  # Note that this derivation provides only the library, but under the
+  # "abc" name, to associate with libabc, which conforms to the
+  # standard library dependency referencing nomenclature.  The binary
+  # is available as a separate package with the "abc-verifier" naming.
+
+  name = "abc-${version}";
+  version = "20160818";
+
+  src = fetchhg {
+    url    = "https://bitbucket.org/alanmi/abc";
+    rev    = "a2e5bc66a68a72ccd267949e5c9973dd18f8932a";
+    sha256 = "09yvhj53af91nc54gmy7cbp7yljfcyj68a87494r5xvdfnsj11gy";
+  };
+
+  buildInputs = [ ];
+  preBuild = ''
+    export buildFlags="CC=$CC CXX=$CXX LD=$CXX ABC_USE_NO_READLINE=1 libabc.a"
+  '';
+
+  # n.b. the following are documented, but libabc.so is not a valid make target:
+  # ABC_USE_PIC=1 libabc.so
+
+  enableParallelBuilding = true;
+  installPhase = ''
+    mkdir -p $out/lib
+    mv libabc.a $out/lib
+    # mv libabc.so $out/lib
+  '';
+
+  meta = {
+    description = "A library for sequential logic synthesis and formal verification";
+    homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
+    license     = stdenv.lib.licenses.mit;
+    platforms   = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.kquick ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9a3674ee6c1..12d57f556b2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18481,6 +18481,7 @@ with pkgs;
 
   ### SCIENCE/LOGIC
 
+  abc = callPackage ../applications/science/logic/abc/libabc.nix {};
   abc-verifier = callPackage ../applications/science/logic/abc {};
 
   abella = callPackage ../applications/science/logic/abella {};
