From: "Sean Haugh" <sean@lfo.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-overlayfs: init at 0.2
Date: Sun, 30 Dec 2018 11:16:05 +0000
Message-ID: <53072.patch.f1f9543768b8@nixpkgs.nixlore.dev>
In-Reply-To: <53072@nixpkgs.nixlore.dev>
References: <53072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53072/commits/f1f9543768b83595fa60bce155d377ceff63bca4
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/fuse-overlayfs/default.nix    | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/filesystems/fuse-overlayfs/default.nix

diff --git a/pkgs/tools/filesystems/fuse-overlayfs/default.nix b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
new file mode 100644
index 000000000000..515fdd4e2608
--- /dev/null
+++ b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
@@ -0,0 +1,27 @@
+{ pkgs, lib, autoreconfHook, pkgconfig, fuse3 }:
+
+let
+  version = "0.2";
+in
+  pkgs.stdenv.mkDerivation {
+    name = "fuse-overlayfs-${version}";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "containers";
+      repo = "fuse-overlayfs";
+      rev = "1e2b65baa2f75eea0e4bab90b5ac81dd8471256c";
+      sha256 = "0a9ix8rqjs5r28jsriyiv4yq7iilmv69x05kf23s1ihzrvrfkl08";
+    };
+
+    nativeBuildInputs = [ autoreconfHook pkgconfig ];
+    buildInputs = [ fuse3 ];
+
+    meta = with lib; {
+      homepage = https://github.com/containers/fuse-overlayfs;
+      description = "FUSE implementation for overlayfs";
+      longDescription = "An implementation of overlay+shiftfs in FUSE for rootless containers.";
+      license = licenses.gpl3;
+      platforms = platforms.unix;
+      maintainers = [ maintainers.ma9e ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aa9f7fe9670..cefe5f0ef22c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2813,6 +2813,8 @@ in
 
   fuse-7z-ng = callPackage ../tools/filesystems/fuse-7z-ng { };
 
+  fuse-overlayfs = callPackage ../tools/filesystems/fuse-overlayfs {};
+
   fusee-launcher = callPackage ../development/tools/fusee-launcher { };
 
   fwknop = callPackage ../tools/security/fwknop { };
