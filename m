From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minc2_simple: init at unstable-2019-11-12
Date: Sat, 26 Oct 2019 17:41:16 +0000
Message-ID: <72038.patch.708def3c76c8@nixpkgs.nixlore.dev>
In-Reply-To: <72038@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038/commits/708def3c76c888aa3992df82b97be41888a6fc63
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/minc2-simple/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/minc2-simple/default.nix

diff --git a/pkgs/development/libraries/minc2-simple/default.nix b/pkgs/development/libraries/minc2-simple/default.nix
new file mode 100644
index 000000000000..1b4408c39985
--- /dev/null
+++ b/pkgs/development/libraries/minc2-simple/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, cmake, libminc }:
+
+stdenv.mkDerivation {
+  version = "unstable-2019-11-12";
+  name    = "minc2-simple";
+
+  src = fetchFromGitHub {
+    owner  = "vfonov";
+    repo   = "minc2-simple";
+    rev    = "5cb5c0e8242885f6f6866cbfa9e1a16de5a9e6b6";
+    sha256 = "sha256:1fmj237mq1vzbn8px4x9ddv9fspzff11na9ird9gaynhp0k9w9s5";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libminc ];
+
+  cmakeFlags = [ "-DBUILD_TESTING=OFF" "-DLIBMINC_DIR=${libminc}/lib/" ];
+
+  # tests don't actually run automatically, e.g., missing input files
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/vfonov/minc2-simple";
+    description = "Simple interface to the libminc medical imaging library";
+    maintainers = with maintainers; [ bcdarwin ];
+    platforms = [ "x86_64-linux" ];
+    license   = licenses.free;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b23103f5b688..332054b31da3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23214,6 +23214,8 @@ in
 
   migrate = callPackage ../applications/science/biology/migrate { };
 
+  minc2_simple = callPackage ../development/libraries/minc2-simple { };
+
   mirtk = callPackage ../development/libraries/science/biology/mirtk { };
 
   muscle = callPackage ../applications/science/biology/muscle { };
