From: "Twan Coenraad" <1204923+tcoenraad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbackrest: 2.58.0 -> 2.60.2
Date: Tue, 17 Nov 2026 08:06:38 +0000
Message-ID: <589381.patch.3974d46dacf2@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381/commits/3974d46dacf283c93a187e3ac64e7381b976dd09
X-GitHub-Login: tcoenraad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pgbackrest/pgbackrest/releases/tag/release%2F2.60.2

2.60.2 fixes the archive-async regression from 2.59.0 with several
repositories (pgbackrest/pgbackrest#2927).

Build fixes needed for 2.59+/2.60.x:
- 2.59.0 added an optional libsystemd dependency (sd_notify). The nixpkgs
  meson hook enables auto features by default, so add systemdLibs on Linux
  and pass -Dlibsystemd=disabled on other platforms (libsystemd does not
  exist there, e.g. macOS).
- The source tree now ships a top-level build/ directory. With meson's
  default build dir inside the source tree, meson 1.12 mis-resolves the
  ../../.. paths in depend_files (ninja: 'build/config.yaml ... missing and
  no known rule'), so use mesonBuildDir = "../build".
- The build.py code generator now imports PyYAML; provide it via
  python3.withPackages (ps: [ ps.pyyaml ]).
- build/build.py starts with #!/usr/bin/env python3 and is executed
  directly by meson custom commands; the Linux sandbox has no
  /usr/bin/env, so patch its shebang with patchShebangs --build.
  Reported by NoobInTheNet in NixOS/nixpkgs#589381.

Assisted-by: Mistral Vibe 3.1.2
Co-Authored-By: Mistral Vibe <vibe@mistral.ai>
Co-authored-by: Francesco <francesco@zanini.me>
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pg/pgbackrest/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index e36b26b43d58..8e2a9e3052b9 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -13,6 +13,7 @@
   pkg-config,
   python3,
   stdenv,
+  systemdLibs,
   zlib,
   zstd,
   nixosTests,
@@ -20,22 +21,32 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgbackrest";
-  version = "2.58.0";
+  version = "2.60.2";
 
   src = fetchFromGitHub {
     owner = "pgbackrest";
     repo = "pgbackrest";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-RxvVqThfGnTCWTaM54Job+2HgJ7baf6ciFYTz496aKQ=";
+    hash = "sha256-wIu8rKAIP2CM/UNLapOQLSwllrrEs1UTyHf+9cinZac=";
   };
 
   strictDeps = true;
 
+  # The source tree ships a top-level build/ directory; with meson's default
+  # build directory (source/build) meson 1.12 mis-resolves ../../.. paths in
+  # depend_files, so keep the build directory outside the source tree.
+  mesonBuildDir = "../build";
+
+  postPatch = ''
+    patchShebangs --build build/build.py
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    python3
+    # build.py code generator needs PyYAML
+    (python3.withPackages (ps: [ ps.pyyaml ]))
   ];
 
   buildInputs = [
@@ -48,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     zlib
     zstd
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
+
+  mesonFlags = lib.optionals (!stdenv.hostPlatform.isLinux) [ "-Dlibsystemd=disabled" ];
 
   passthru.tests = nixosTests.pgbackrest;
 
