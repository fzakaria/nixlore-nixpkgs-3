From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add boxfs: FUSE file system for box.com accounts
Date: Fri, 09 Jan 2015 09:32:16 +0000
Message-ID: <5656.patch.bec3dd5dd5ab@nixpkgs.nixlore.dev>
In-Reply-To: <5656@nixpkgs.nixlore.dev>
References: <5656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5656/commits/bec3dd5dd5ab2c64722b255841aa0d0c87164cd3
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/boxfs/default.nix | 55 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/filesystems/boxfs/default.nix

diff --git a/pkgs/tools/filesystems/boxfs/default.nix b/pkgs/tools/filesystems/boxfs/default.nix
new file mode 100644
index 000000000000..60bb1069a172
--- /dev/null
+++ b/pkgs/tools/filesystems/boxfs/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, fetchgit, curl, fuse, libxml2, pkgconfig }:
+
+let
+  version = "2-20150109";
+  srcs = {
+    boxfs2 = fetchgit {
+      url = git://github.com/drotiro/boxfs2.git;
+      rev = "d7018b0546d2dae956ae3da3fb95d2f63fa6d3ff";
+      sha256 = "c22402373589221371f32ec9c86813d5d41aeb1f3a8e2004019019af2f1d8785";
+    };
+    libapp = fetchgit {
+      url = git://github.com/drotiro/libapp.git;
+      rev = "febebe2bc0fb88d57bdf4eb4a2a54c9eeda3f3d8";
+      sha256 = "dbae0e80cd926a45dcf267d33ed03434b377c758a4d1d556f39f7f17255a650e";
+    };
+    libjson = fetchgit {
+      url = git://github.com/vincenthz/libjson.git;
+      rev = "75a7f50fca2c667bc5f32cdd6dd98f2b673f6657";
+      sha256 = "7c1c71b2cc61dce06870d33f07f91bc2fccd3f1e3440bb5c30d41282dfd01aee";
+    };
+  };
+in stdenv.mkDerivation {
+  name = "boxfs-${version}";
+
+  src = srcs.boxfs2;
+  prePatch = with srcs; ''
+    substituteInPlace Makefile --replace "git pull" "true"
+    cp -a --no-preserve=mode ${libapp} libapp
+    cp -a --no-preserve=mode ${libjson} libjson
+  '';
+
+  buildInputs = [ curl fuse libxml2 pkgconfig ];
+
+  buildFlags = "static";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install boxfs boxfs-init $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "FUSE file system for box.com accounts";
+    longDescription = ''
+      Store files on box.com (an account is required). The first time you run
+      boxfs, you will need to complete the authentication (oauth2) process and
+      grant access to your box.com account. Just follow the instructions on
+      the terminal and in your browser. When you've done using your files,
+      unmount the file system with `fusermount -u mountpoint`.
+    '';
+    homepage = https://github.com/drotiro/boxfs2;
+    license = with licenses; gpl3;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66dba26f70cf..97fe38551cd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -653,6 +653,8 @@ let
 
   bootchart = callPackage ../tools/system/bootchart { };
 
+  boxfs = callPackage ../tools/filesystems/boxfs { };
+
   bro = callPackage ../applications/networking/ids/bro { };
 
   bsod = callPackage ../misc/emulators/bsod { };
