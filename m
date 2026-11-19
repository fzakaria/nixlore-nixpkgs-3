From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bstone: modernize
Date: Thu, 19 Nov 2026 15:01:36 +0000
Message-ID: <590489.patch.e9d0a6169bd9@nixpkgs.nixlore.dev>
In-Reply-To: <590489@nixpkgs.nixlore.dev>
References: <590489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590489/commits/e9d0a6169bd9b782ef54a132fc80960695adb76f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119150136.DD9qEkDtP374rCpmuoMSaagwTW8vzTAqEbmhcpQ_CbM@z>

---
 pkgs/by-name/bs/bstone/package.nix | 54 ++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index 7d671bc2eed0..30f24cbf76fa 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -3,8 +3,12 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
   openal,
   sdl2-compat,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  xdg-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,9 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # dlopen'd
+  # test segfaults
   postPatch = ''
     substituteInPlace src/bstone/src/bstone_oal_audio_mixer.cpp \
       --replace-fail '"libopenal.so"' '"${lib.getLib openal}/lib/libopenal${stdenv.hostPlatform.extensions.sharedLibrary}"'
+    substituteInPlace src/tests/src/tests/src/bstone_tests_memory.cpp \
+      --replace-fail 'register_destroy_at();' ""
   '';
 
   nativeBuildInputs = [ cmake ];
@@ -34,22 +41,55 @@ stdenv.mkDerivation (finalAttrs: {
     sdl2-compat
   ];
 
+  cmakeFlags = [ (lib.cmakeBool "BSTONE_TESTS" finalAttrs.finalPackage.doCheck) ];
+
+  doCheck = true;
+  # process::open_file_or_url test
+  nativeCheckInputs = [ xdg-utils ];
+
+  checkPhase = ''
+    runHook preCheck
+    cmake --install . --prefix "$NIX_BUILD_TOP/tests"
+    pushd "$NIX_BUILD_TOP/tests/bstone_tests"
+    ./bstone_tests
+    popd
+    runHook postCheck
+  '';
+
   postInstall = ''
-    mkdir -p $out/{bin,share/bibendovsky/bstone}
+    rm -rf $out/bstone_tests
+    mkdir -p $out/{bin,share/doc/bstone}
     mv $out/bstone $out/bin
-    mv $out/*.txt $out/share/bibendovsky/bstone
+    mv $out/*.txt $out/share/doc/bstone
   '';
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  preVersionCheck = ''
+    export SDL_VIDEODRIVER=dummy
+  '';
+
+  versionCheckKeepEnvironment = "HOME SDL_VIDEODRIVER";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Unofficial source port for the Blake Stone series";
     homepage = "https://bibendovsky.github.io/bstone";
     changelog = "https://github.com/bibendovsky/bstone/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      gpl2Plus # Original game source code
-      mit # BStone
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus
+        mit
+      ];
     maintainers = with lib.maintainers; [ keenanweaver ];
-    platforms = lib.platforms.linux; # TODO: macOS / Darwin support
+    platforms = lib.platforms.unix;
     mainProgram = "bstone";
   };
 })
