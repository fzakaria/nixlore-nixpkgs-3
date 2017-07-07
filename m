From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add ABC verifier library in addition to the executable.
Date: Fri, 07 Jul 2017 04:49:57 +0000
Message-ID: <27198.patch.935448e0ff0a@nixpkgs.nixlore.dev>
In-Reply-To: <27198@nixpkgs.nixlore.dev>
References: <27198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27198/commits/935448e0ff0af2c6f34816a03bfc41dd29737134
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/logic/abc/libabc.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/science/logic/abc/libabc.nix

diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
new file mode 100644
index 000000000000..1b119e08caa9
--- /dev/null
+++ b/pkgs/applications/science/logic/abc/libabc.nix
@@ -0,0 +1,35 @@
+{ fetchhg, stdenv, pkgs }:
+
+stdenv.mkDerivation rec {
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
+    description = "A tool for sequential logic synthesis and formal verification";
+    homepage    = "https://people.eecs.berkeley.edu/~alanmi/abc/abc.htm";
+    license     = stdenv.lib.licenses.mit;
+    platforms   = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61406ae271d7..ca12bd27d123 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17921,6 +17921,8 @@ with pkgs;
 
   abc-verifier = callPackage ../applications/science/logic/abc {};
 
+  abc = callPackage ../applications/science/logic/abc/libabc.nix {};
+
   abella = callPackage ../applications/science/logic/abella {};
 
   alt-ergo = callPackage ../applications/science/logic/alt-ergo {
