From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yuzu: init at 2019-05-03
Date: Tue, 26 Mar 2019 00:44:31 +0000
Message-ID: <58312.patch.74cdd032c69f@nixpkgs.nixlore.dev>
In-Reply-To: <58312@nixpkgs.nixlore.dev>
References: <58312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58312/commits/74cdd032c69f481b3dd3ac40d58cafcbf307834f
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/yuzu/default.nix | 35 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/misc/emulators/yuzu/default.nix

diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
new file mode 100644
index 000000000000..e7e7f05cfaec
--- /dev/null
+++ b/pkgs/misc/emulators/yuzu/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, boost, cmake, git, python2, perl, qtbase, SDL2 }:
+
+stdenv.mkDerivation rec {
+  pname = "yuzu";
+  version = "unstable-2019-05-03";
+
+  src = fetchFromGitHub {
+    owner = "yuzu-emu";
+    repo = "yuzu";
+    fetchSubmodules = true;
+    deepClone = true;  # Yuzu's CMake submodule check uses .git presence.
+    branchName = "master";  # For nicer in-app version numbers.
+    rev = "1f72bb733f743d55ac890c990f0fefea9a0ef290";
+    sha256 = "0lvw1i3601ycc6ipnssq398hcgsaq2an91wic46ppd5qqlck50fi";
+  };
+
+  nativeBuildInputs = [ cmake git perl python2 ];
+  buildInputs = [ boost qtbase SDL2 ];
+
+  cmakeFlags = [
+    # Disable as much vendoring as upstream allows. We still use vendored
+    # libunicorn since the fork used by Yuzu is significantly different.
+    "-DYUZU_USE_BUNDLED_QT=OFF"
+    "-DYUZU_USE_BUNDLED_SDL2=OFF"
+    "-DYUZU_USE_BUNDLED_UNICORN=ON"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Experimental open-source emulator for the Nintendo Switch";
+    homepage = "https://yuzu-emu.org";
+    license = licenses.gpl2Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ delroth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b86fa5c3d087..9f7a2f366056 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6751,6 +6751,8 @@ in
 
   you-get = python3Packages.callPackage ../tools/misc/you-get { };
 
+  yuzu = libsForQt5.callPackage ../misc/emulators/yuzu { };
+
   zbackup = callPackage ../tools/backup/zbackup {};
 
   zbar = callPackage ../tools/graphics/zbar { };
