From: "Ivar" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicorn-emulator-git: init at unstable-2020-05-18
Date: Mon, 18 May 2020 13:11:57 +0000
Message-ID: <88069.patch.1603e03806bf@nixpkgs.nixlore.dev>
In-Reply-To: <88069@nixpkgs.nixlore.dev>
References: <88069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88069/commits/1603e03806bfac5c2c7498317a741c8c3a69e276
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/unicorn-emu/git.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/unicorn-emu/git.nix

diff --git a/pkgs/development/libraries/unicorn-emu/git.nix b/pkgs/development/libraries/unicorn-emu/git.nix
new file mode 100644
index 000000000000..c70604cc01ed
--- /dev/null
+++ b/pkgs/development/libraries/unicorn-emu/git.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, pkgconfig, python }:
+
+stdenv.mkDerivation rec {
+  pname = "unicorn-emulator-git";
+  version = "unstable-2020-05-18";
+
+  src = fetchFromGitHub {
+    owner = "unicorn-engine";
+    repo = "unicorn";
+    rev = "2c66acf4ee967e8397dd3d935ff14164fd4b2431";
+    sha256 = "1sjsrcw6jj3vjdlg5naydfpdcrzlzxxki3zsqx6slzn0pbfhpcdj";
+  };
+
+  configurePhase = '' patchShebangs make.sh '';
+  buildPhase = '' ./make.sh '' + stdenv.lib.optionalString stdenv.isDarwin "macos-universal-no";
+  installPhase = '' env PREFIX=$out ./make.sh install '';
+
+  nativeBuildInputs = [ pkgconfig python ];
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Lightweight multi-platform CPU emulator library";
+    homepage    = "http://www.unicorn-engine.org";
+    license     = stdenv.lib.licenses.gpl2;
+    platforms   = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.ivar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf92cae7a6ac..5cb31d241764 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1388,6 +1388,7 @@ in
 
   capstone = callPackage ../development/libraries/capstone { };
   unicorn-emu = callPackage ../development/libraries/unicorn-emu { };
+  unicorn-emu-git = callPackage ../development/libraries/unicorn-emu/git.nix { };
 
   casync = callPackage ../applications/networking/sync/casync {
     sphinx = python3Packages.sphinx;
