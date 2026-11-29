From: "Simon" <simongvanderweij@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nightcap: init at 0.7.0
Date: Sun, 29 Nov 2026 13:29:13 +0000
Message-ID: <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036/commits/964973d81b017a0d47daaaa851cf31345fba69fa
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nightcap/package.nix | 126 +++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/ni/nightcap/package.nix

diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
new file mode 100644
index 000000000000..79fdee63f5e0
--- /dev/null
+++ b/pkgs/by-name/ni/nightcap/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  capstone,
+  cmake,
+  curl,
+  elfutils,
+  ffmpeg,
+  fontconfig,
+  gamemode,
+  glib-networking,
+  gtk4,
+  libadwaita,
+  libglvnd,
+  libplacebo,
+  libpng,
+  libsecret,
+  libyaml,
+  makeBinaryWrapper,
+  minizip,
+  ninja,
+  nix-update-script,
+  nlohmann_json,
+  openssl,
+  pkg-config,
+  sdl3,
+  sdl3-ttf,
+  utf8proc,
+  versionCheckHook,
+  vulkan-loader,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nightcap";
+  version = "0.7.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "CoderDayton";
+    repo = "nightcap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5i3evzYayCLXQB9NbIsAGOx6G0hXSh1iqKjYtHUg99A=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    capstone
+    curl
+    elfutils
+    ffmpeg
+    fontconfig
+    glib-networking
+    gtk4
+    libadwaita
+    libglvnd
+    libplacebo
+    libpng
+    libsecret
+    libyaml
+    minizip
+    nlohmann_json
+    openssl
+    sdl3
+    sdl3-ttf
+    utf8proc
+    webkitgtk_6_0
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "MOCKTAIL_BUILD_FREEBSD_SOCKET_HELPER" false)
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "libexec")
+    (lib.cmakeFeature "MOCKTAIL_DEFAULT_COMPATIBILITY_MANIFEST" "${placeholder "out"}/share/mocktail/metadata/roblox_compatibility.json")
+    (lib.cmakeFeature "MOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST" "${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json")
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postFixup = ''
+    rm $out/bin/mocktail
+    makeWrapper $out/libexec/mocktail/mocktail $out/bin/mocktail \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          ffmpeg
+          gamemode
+          libglvnd
+          vulkan-loader
+        ]
+      }
+    ln -s mocktail $out/bin/nightcap
+  '';
+
+  dontWrapGApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Android x86-64 Roblox compatibility runtime for Linux";
+    homepage = "https://github.com/CoderDayton/nightcap";
+    changelog = "https://github.com/CoderDayton/nightcap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      inomish
+      coderdayton
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "mocktail";
+  };
+})
