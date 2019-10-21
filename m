From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pifs: add
Date: Mon, 21 Oct 2019 06:18:07 +0000
Message-ID: <71504.patch.2c2a165b0eb8@nixpkgs.nixlore.dev>
In-Reply-To: <71504@nixpkgs.nixlore.dev>
References: <71504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71504/commits/2c2a165b0eb8906e18314f582779f0f34e9cd434
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/pifs/default.nix | 38 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/filesystems/pifs/default.nix

diff --git a/pkgs/tools/filesystems/pifs/default.nix b/pkgs/tools/filesystems/pifs/default.nix
new file mode 100644
index 000000000000..8d27c13acf81
--- /dev/null
+++ b/pkgs/tools/filesystems/pifs/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, fuse }:
+
+let
+  version = "1.0";
+in stdenv.mkDerivation {
+  pname = "pifs";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "philipl";
+    repo = "pifs";
+    rev = "3d9cc9db6a01234833c3d77c0846e20485763639";
+    sha256 = "15xkq9xqpsmanm57xs0vvpl9c5v2g63ywp4gd8l6lkz4gsw3ailp";
+  };
+
+  preConfigure = ''
+    export PKG_CONFIG=${pkgconfig}/bin/pkg-config
+    export FUSE_CFLAGS="-I ${fuse}/include/fuse"
+    export FUSE_LIBS="-L ${fuse}/lib -lfuse"
+  '';
+
+  nativeBuildInputs = [ pkgconfig autoreconfHook ];
+
+  propagatedBuildInputs = [ fuse ];
+
+  NIX_CFLAGS_COMPILE = ''
+    -D_FILE_OFFSET_BITS=64
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Data-free filesystem";
+    homepage = https://github.com/philipl/pifs ;
+    license = licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ chessai ];
+    platforms = platforms.linux;
+    inherit version;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb4abbfc270d..d35fc38c05c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1919,6 +1919,8 @@ in
 
   photon = callPackage ../tools/networking/photon { };
 
+  pifs = callPackage ../tools/filesystems/pifs { };
+
   playerctl = callPackage ../tools/audio/playerctl { };
 
   ps_mem = callPackage ../tools/system/ps_mem { };
