From: "Andrew Dunham" <andrew@du.nham.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corretto8: init at 8.212.04.2
Date: Mon, 04 Feb 2019 02:49:35 +0000
Message-ID: <55156.patch.51b8fa8167eb@nixpkgs.nixlore.dev>
In-Reply-To: <55156@nixpkgs.nixlore.dev>
References: <55156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55156/commits/51b8fa8167ebba9c5684544f8533354f87eb2a43
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/openjdk/corretto.nix            | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/compilers/openjdk/corretto.nix

diff --git a/pkgs/development/compilers/openjdk/corretto.nix b/pkgs/development/compilers/openjdk/corretto.nix
new file mode 100644
index 000000000000..9dc5eb67795c
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/corretto.nix
@@ -0,0 +1,84 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, bash
+, openjdk8
+
+, ...
+}:
+
+let
+  version = "8.212.04.2";
+  src = fetchFromGitHub {
+    owner  = "corretto";
+    repo   = "corretto-8";
+    rev    = "709b72ea0c99171cc284e220b844dc333d9e6880";
+    sha256 = "0p16vp959q9wyrj74jqdg0708mljbbjra87vjkm10bnd40wg1ia2";
+  };
+
+  name = "corretto-${version}";
+
+  # In the form: $MAJOR.$UPDATE.$BUILD.$REVISION
+  tokens = lib.splitString "." version;
+
+  majorVersion     = builtins.elemAt tokens 0;
+  updateVersion    = builtins.elemAt tokens 1;
+  buildNumber      = builtins.elemAt tokens 2;
+  correttoRevision = builtins.elemAt tokens 3;
+
+  corretto = openjdk8.overrideAttrs (oldAttrs: rec {
+    inherit name version src;
+
+    # Override upstream sources and directory auto-detection; Corretto includes
+    # everything in the same repository.
+    srcs = null;
+    sourceRoot = null;
+
+    # OpenJDK sources in the repo are stored under './src'
+    postUnpack = ''
+      sourceRoot+=/src
+    '' + (oldAttrs.postUnpack or "");
+
+    # Don't need the 'move everything to the same directory' steps that the main
+    # recipe does.
+    prePatch = null;
+
+    patches = oldAttrs.patches ++ [
+      # Suppress an error from -Wformat
+      (fetchpatch {
+        url = "http://icedtea.classpath.org/hg/icedtea8/raw-file/cea1a48810dd/patches/pr3597.patch";
+        sha256 = "1dy79l5jq8npdx35i9aq9xai5lz9k35db65phkvham69ch4564g7";
+      })
+    ];
+
+    # The configure script isn't marked as executable, so we need to run it
+    # directly with Bash.
+    configureScript = "${bash}/bin/bash ./configure";
+
+    # Pass correct build versions
+    configureFlags = oldAttrs.configureFlags ++[
+      "--with-update-version=${updateVersion}"
+      "--with-build-number=b${buildNumber}"
+      "--with-corretto-revision=${correttoRevision}"
+      "--disable-zip-debug-info"
+    ];
+
+    # Needed because otherwise we get a warning about _FORTIFY_SOURCE
+    NIX_CFLAGS_COMPILE = "-O1";
+
+    meta = with stdenv.lib; {
+      homepage = https://aws.amazon.com/corretto/;
+      license = licenses.gpl2Classpath;
+      description = "No-cost, multiplatform, production-ready distribution of OpenJDK";
+      maintainers = with maintainers; [ andrew-d ];
+      platforms = platforms.linux;
+    };
+
+    passthru = {
+      inherit (openjdk8) architecture;
+      home = "${corretto}/lib/openjdk";
+    };
+  });
+
+in corretto
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13bc8ebfaf04..6e31c83f8476 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7493,6 +7493,11 @@ in
         inherit installjdk pluginSupport;
       });
 
+  corretto8 = callPackage ../development/compilers/openjdk/corretto.nix {
+    bootjdk = bootjdk.override { version = "8"; };
+    inherit (gnome2) GConf gnome_vfs;
+  };
+
   javacard-devkit = pkgsi686Linux.callPackage ../development/compilers/javacard-devkit { };
 
   jikes = callPackage ../development/compilers/jikes { };
