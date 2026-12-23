From: "swsammy" <g.0gn15@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libgit2_2: init at 2.0.0
Date: Wed, 23 Dec 2026 23:53:04 +0000
Message-ID: <606708.patch.8dafdbeaf345@nixpkgs.nixlore.dev>
In-Reply-To: <606708@nixpkgs.nixlore.dev>
References: <606708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606708/commits/8dafdbeaf345828cc829a40bf261a952e7b16862
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)

(cherry picked from commit 49d948df8e36998224db9b2e6701cdf5c81c3612)
---
 pkgs/by-name/li/libgit2/package.nix | 81 ++++++++++++++++++-----------
 pkgs/top-level/all-packages.nix     |  5 ++
 2 files changed, 56 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 45f9c529e4bf..cddee3395be5 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -19,11 +19,13 @@
   withGssapi ? false,
   withExperimentalSha256 ? false,
   krb5,
+  version ? "1.9.7",
+  hash ? "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
-  version = "1.9.7";
+  inherit version;
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
   strictDeps = true;
@@ -39,26 +41,40 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libgit2";
     repo = "libgit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=";
+    inherit hash;
   };
 
-  cmakeFlags = [
-    "-DREGEX_BACKEND=pcre2"
-    "-DUSE_HTTP_PARSER=llhttp"
-    "-DUSE_SSH=ON"
-    (lib.cmakeBool "USE_GSSAPI" withGssapi)
-    (lib.cmakeBool "EXPERIMENTAL_SHA256" withExperimentalSha256)
-    "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isWindows [
-    "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"
-    # For ws2_32, referred to by a `*.pc` file
-    "-DCMAKE_LIBRARY_PATH=${stdenv.cc.libc}/lib"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isOpenBSD [
-    # openbsd headers fail with default c90
-    "-DCMAKE_C_STANDARD=99"
-  ];
+  cmakeFlags =
+    (
+      if lib.versionAtLeast finalAttrs.version "2" then
+        [
+          "-DUSE_REGEX=pcre2"
+          "-DUSE_HTTP_PARSER=llhttp"
+          "-DUSE_SSH=ON"
+          "-DUSE_COMPRESSION=zlib"
+          (lib.cmakeBool "USE_AUTH_NEGOTIATE" withGssapi)
+        ]
+      else
+        [
+          "-DREGEX_BACKEND=pcre2"
+          "-DUSE_HTTP_PARSER=llhttp"
+          "-DUSE_SSH=ON"
+          (lib.cmakeBool "USE_GSSAPI" withGssapi)
+          (lib.cmakeBool "EXPERIMENTAL_SHA256" withExperimentalSha256)
+        ]
+    )
+    ++ [
+      "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isWindows [
+      "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"
+      # For ws2_32, referred to by a `*.pc` file
+      "-DCMAKE_LIBRARY_PATH=${stdenv.cc.libc}/lib"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isOpenBSD [
+      # openbsd headers fail with default c90
+      "-DCMAKE_C_STANDARD=99"
+    ];
 
   nativeBuildInputs = [
     cmake
@@ -94,18 +110,23 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  postInstall = lib.optionalString withExperimentalSha256 ''
-    # Downstream Rust bindings (git2-rs / git2-sys) expect experimental headers
-    # to be located at 'git2/experimental.h', but upstream libgit2 installs them
-    # into 'git2-experimental/' when EXPERIMENTAL_SHA256 is enabled.
-    ln -s git2-experimental $dev/include/git2
-  '';
+  # SHA-256 object format is standard in libgit2 >= 2.0 (EXPERIMENTAL_SHA256 was removed).
+  postInstall =
+    lib.optionalString (lib.versionOlder finalAttrs.version "2" && withExperimentalSha256)
+      ''
+        # Downstream Rust bindings (git2-rs / git2-sys) expect experimental headers
+        # to be located at 'git2/experimental.h', but upstream libgit2 installs them
+        # into 'git2-experimental/' when EXPERIMENTAL_SHA256 is enabled.
+        ln -s git2-experimental $dev/include/git2
+      '';
 
-  passthru.tests = lib.mapAttrs (_: v: v.override { libgit2 = finalAttrs.finalPackage; }) {
-    inherit libgit2-glib;
-    inherit (python3Packages) pygit2;
-    inherit (gitstatus) romkatv_libgit2;
-  };
+  passthru.tests = lib.optionalAttrs (lib.versionOlder finalAttrs.version "2") (
+    lib.mapAttrs (_: v: v.override { libgit2 = finalAttrs.finalPackage; }) {
+      inherit libgit2-glib;
+      inherit (python3Packages) pygit2;
+      inherit (gitstatus) romkatv_libgit2;
+    }
+  );
 
   meta = {
     changelog = "https://github.com/libgit2/libgit2/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 040c1562741a..d1832062839d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5506,6 +5506,11 @@ with pkgs;
   # `libffiReal` is provided in case the upstream libffi package is needed on Darwin instead of the fork.
   libffi = if stdenv.hostPlatform.isDarwin then darwin.libffi else libffiReal;
 
+  libgit2_2 = callPackage ../by-name/li/libgit2/package.nix {
+    version = "2.0.0";
+    hash = "sha256-LnQBAxITKT6aJsRVVaO1e1MOrKoTuOkFcl605bcCWoc=";
+  };
+
   # https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgpg-error.git;a=blob;f=README;h=fd6e1a83f55696c1f7a08f6dfca08b2d6b7617ec;hb=70058cd9f944d620764e57c838209afae8a58c78#l118
   libgpg-error-gen-posix-lock-obj = libgpg-error.override {
     genPosixLockObjOnly = true;
