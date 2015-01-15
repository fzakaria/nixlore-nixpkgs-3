From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add package: ctodo
Date: Thu, 15 Jan 2015 22:02:46 +0000
Message-ID: <5794.patch.ddc0d4311544@nixpkgs.nixlore.dev>
In-Reply-To: <5794@nixpkgs.nixlore.dev>
References: <5794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5794/commits/ddc0d431154487490ce6018eef969d0578afae85
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ctodo/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  5 +++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/ctodo/default.nix

diff --git a/pkgs/applications/misc/ctodo/default.nix b/pkgs/applications/misc/ctodo/default.nix
new file mode 100644
index 000000000000..fbb1701dd226
--- /dev/null
+++ b/pkgs/applications/misc/ctodo/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, cmake, fetchgit, ncurses }:
+
+let
+  version = "1.1";
+in
+stdenv.mkDerivation {
+  name = "ctodo-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/Acolarh/ctodo.git";
+    rev = "de478f5028a1b167bfdb6dd4160d83d9ef7db839";
+    sha256 = "3a43a6237e8fe5b37ca7d5abc88c20158f2cff1f8b98762c404e6f24d4b7993e";
+  };
+
+  buildInputs = [ stdenv cmake ncurses ];
+
+  configurePhase = ''
+    cmake -DCMAKE_INSTALL_PREFIX=$out .
+  '';
+
+  meta = {
+    homepage = "http://ctodo.apakoh.dk/";
+    description = "A simple ncurses-based task list manager.";
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 895977fc4fa7..bdb456209961 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4540,6 +4540,11 @@ let
     inherit pkgs ctags writeScriptBin;
   };
 
+  ctodo = callPackage ../applications/misc/ctodo {
+    cmake = cmake;
+    ncurses = ncurses;
+  };
+
   cmake = callPackage ../development/tools/build-managers/cmake { };
 
   cmake-3_0 = callPackage ../development/tools/build-managers/cmake/3.0.nix { };
