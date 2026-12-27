From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sudachi-rs: 0.6.11 -> 0.7.0
Date: Sun, 27 Dec 2026 23:52:58 +0000
Message-ID: <608276.patch.3ea7c9b70372@nixpkgs.nixlore.dev>
In-Reply-To: <608276@nixpkgs.nixlore.dev>
References: <608276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608276/commits/3ea7c9b70372d6f6e7df5b03d08da2496b765a9f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WorksApplications/sudachi.rs/blob/v0.7.0/CHANGELOG.md

- The default config is now embedded in the binary and looks up
  system.dic in $PWD; point it at the installed dictionary instead.
- python3Packages.sudachipy: build with maturin, as setup.py was dropped.

Cargo 1.100 enables the new build-dir layout by default, so the test
binaries no longer sit next to the dev-dependency plugin libraries that
`sudachi/tests/resources/sudachi.json` loads via `$exe/`. Opt out of the
new layout until upstream adapts.
---
 pkgs/by-name/su/sudachi-rs/package.nix           | 16 +++++++++++-----
 .../python-modules/sudachipy/default.nix         | 15 +++------------
 2 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/su/sudachi-rs/package.nix b/pkgs/by-name/su/sudachi-rs/package.nix
index 9bb716adda66..7ebdefefbd35 100644
--- a/pkgs/by-name/su/sudachi-rs/package.nix
+++ b/pkgs/by-name/su/sudachi-rs/package.nix
@@ -10,21 +10,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sudachi-rs";
-  version = "0.6.11";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "WorksApplications";
     repo = "sudachi.rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UHJSojDJ5EpoXvXj3qIs2s9Kzg7JrPQhi7o6WWF4Y5o=";
+    hash = "sha256-V8PEsM5phVthphH9LnibQRn1G9n/26gRvOi57UhbaUc=";
   };
 
+  # The default config is embedded in the binary and looks for system.dic in
+  # $PWD; point it at the dictionary installed alongside the binary.
   postPatch = ''
-    substituteInPlace sudachi/src/config.rs \
-      --replace '"resources"' '"${placeholder "out"}/share/resources"'
+    substituteInPlace resources/sudachi.json \
+      --replace-fail '"system.dic"' '"${placeholder "out"}/share/resources/system.dic"'
   '';
 
-  cargoHash = "sha256-qWuFY97qPoKVxWp29ywaMEr2fTc0Y4wDR9LK+40r6QI=";
+  cargoHash = "sha256-qWRIYl/wv4aHfSlSSfef/6FA5lZbQY/whA4q+MQjx1c=";
 
   # prepare the resources before the build so that the binary can find sudachidict
   preBuild = ''
@@ -32,6 +34,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 resources/* -t $out/share/resources
   '';
 
+  # Tests load plugins from `$exe/deps`, which only holds them with cargo's
+  # old build-dir layout.
+  env.__CARGO_TEMPORARY_BUILD_DIR_NEW_LAYOUT_OPT_OUT = "1";
+
   passthru = {
     updateScript = writeScript "update.sh" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/development/python-modules/sudachipy/default.nix b/pkgs/development/python-modules/sudachipy/default.nix
index 3efd9a8fdf7e..6d48f4ba0f5d 100644
--- a/pkgs/development/python-modules/sudachipy/default.nix
+++ b/pkgs/development/python-modules/sudachipy/default.nix
@@ -2,12 +2,9 @@
   lib,
   stdenv,
   buildPythonPackage,
-  cargo,
   libiconv,
   rustPlatform,
-  rustc,
   sudachi-rs,
-  setuptools-rust,
   pytestCheckHook,
   sudachidict-core,
   tokenizers,
@@ -15,28 +12,22 @@
 }:
 
 buildPythonPackage rec {
-  format = "setuptools";
   pname = "sudachipy";
   inherit (sudachi-rs) src version;
+  pyproject = true;
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-qWuFY97qPoKVxWp29ywaMEr2fTc0Y4wDR9LK+40r6QI";
+    hash = "sha256-qWRIYl/wv4aHfSlSSfef/6FA5lZbQY/whA4q+MQjx1c=";
   };
 
   nativeBuildInputs = [
-    cargo
     rustPlatform.cargoSetupHook
-    rustc
-    setuptools-rust
+    rustPlatform.maturinBuildHook
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  preBuild = ''
-    cd python
-  '';
-
   # avoid infinite recursion due to sudachidict
   doCheck = false;
 
