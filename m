From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dart.livekit_ffi: init
Date: Fri, 25 Dec 2026 23:00:52 +0000
Message-ID: <607431.patch.f18747b1e18b@nixpkgs.nixlore.dev>
In-Reply-To: <607431@nixpkgs.nixlore.dev>
References: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431/commits/f18747b1e18b650a647a799f7ef10e54a93067f0
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230052.xfJskYCeqJ_76baPCI9r4Aqph-x296MoD93BJ7HB864@z>

introduced in order to build fluffychat 2.12.0

Assisted-by: pi-coding-agent with qwen3.8-flash
---
 .../dart/package-source-builders/default.nix  |  1 +
 .../livekit_ffi/default.nix                   | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/livekit_ffi/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index ee269b84b37a..ff40560a92a9 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -10,6 +10,7 @@
   fvp = callPackage ./fvp { };
   handy_window = callPackage ./handy-window { };
   hotkey_manager_linux = callPackage ./hotkey_manager_linux { };
+  livekit_ffi = callPackage ./livekit_ffi { };
   matrix = callPackage ./matrix { };
   media_kit = callPackage ./media_kit { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/livekit_ffi/default.nix b/pkgs/development/compilers/dart/package-source-builders/livekit_ffi/default.nix
new file mode 100644
index 000000000000..8fa94bc8cb5e
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/livekit_ffi/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+{ version, src, ... }:
+
+let
+  prebuilts = {
+    aarch64-linux = {
+      triple = "aarch64-unknown-linux-gnu";
+      hashes = {
+        _0_16_0 = "sha256-SfFMHpT5Mde50X5axRT5yNJgz1j1XdyXNhbS4TKEmRs=";
+      };
+    };
+    x86_64-linux = {
+      triple = "x86_64-unknown-linux-gnu";
+      hashes = {
+        _0_16_0 = "sha256-nA4flLOlNSiAviGW1PI1Ja/H9FARtL6Eh2rQmNa9VPc=";
+      };
+    };
+  };
+
+  prebuilt =
+    prebuilts.${stdenv.hostPlatform.system} or (throw ''
+      livekit_ffi: no prebuilt library for ${stdenv.hostPlatform.system}.
+      Declare its rust target triple in pkgs/development/compilers/dart/package-source-builders/livekit_ffi/default.nix.
+    '');
+
+  hashKey = "_" + (lib.replaceStrings [ "." "-" ] [ "_" "_" ] version);
+
+  liblivekit_ffi = fetchzip {
+    url = "https://github.com/livekit/rust-sdks/releases/download/livekit-ffi/v${version}/build-${prebuilt.triple}.zip";
+    hash =
+      prebuilt.hashes.${hashKey} or (throw ''
+        Unsupported version of pub 'livekit_ffi': '${version}' on '${stdenv.hostPlatform.system}'
+        Get sha256 of build-${prebuilt.triple}.zip
+        from https://github.com/livekit/rust-sdks/tags, look for the tags starting with `livekit-ffi`.
+        Define the version its hash in pkgs/development/compilers/dart/package-source-builders/livekit_ffi/default.nix.
+      '');
+  };
+in
+stdenv.mkDerivation {
+  pname = "livekit_ffi";
+  inherit version src;
+  inherit (src) passthru;
+
+  dontBuild = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . -T "$out/"
+    chmod -R u+w "$out"
+    cp '${liblivekit_ffi}/liblivekit_ffi.so' "$out/${src.passthru.packageRoot or "."}/"
+
+    runHook postInstall
+  '';
+
+  meta.sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+}
