From: "semka612" <smgmail987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neuro-karaoke-wrapper: init at 1.9.0
Date: Fri, 18 Dec 2026 21:06:40 +0000
Message-ID: <604403.patch.c7d5f5510ed9@nixpkgs.nixlore.dev>
In-Reply-To: <604403@nixpkgs.nixlore.dev>
References: <604403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604403/commits/c7d5f5510ed9dc426314b0778a625d46fbd0dccb
X-GitHub-Login: semka612
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/neuro-karaoke-wrapper/package.nix      | 111 ++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix

diff --git a/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix b/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix
new file mode 100644
index 000000000000..307199cc6cd0
--- /dev/null
+++ b/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  autoPatchelfHook,
+  makeWrapper,
+  stdenv,
+  alsa-lib,
+  fontconfig,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  dbus,
+  wl-clipboard,
+  xclip,
+  xdg-utils,
+  nix-update-script,
+  proxy ? null,
+}:
+let
+  proxyFlags = lib.optionalString (proxy != null) (
+    lib.concatMapStringsSep " " (var: "--set-default ${var} ${lib.escapeShellArg proxy}") [
+      "HTTP_PROXY"
+      "HTTPS_PROXY"
+    ]
+  );
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "neuro-karaoke-wrapper";
+  version = "1.9.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AferilVT";
+    repo = "neuro-karaoke-wrapper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1TRDmykNBmp+zyf/pZa65TfqzItjnFQOheyw4Ukg+bc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/Desktop";
+
+  cargoHash = "sha256-bGhTcl5rjmSnpDPGEu3xVbbVWw29SVCl/O2g+CCueNc=";
+  cargoBuildFlags = [
+    "-p"
+    "nk-app"
+  ];
+  doCheck = false;
+
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fontconfig
+    stdenv.cc.cc.lib
+  ];
+
+  runtimeDependencies = [
+    fontconfig
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    dbus
+  ];
+
+  postInstall = ''
+    install -Dm644 packaging/linux/neurokaraoke.desktop \
+      $out/share/applications/neurokaraoke.desktop
+    substituteInPlace $out/share/applications/neurokaraoke.desktop \
+      --replace-fail "Exec=/usr/bin/neurokaraoke" "Exec=neurokaraoke"
+    install -Dm644 crates/nk-app/assets/icon-256.png \
+      $out/share/icons/hicolor/256x256/apps/neurokaraoke.png
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/neurokaraoke \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          wl-clipboard
+          xclip
+          xdg-utils
+        ]
+      } \
+    ${proxyFlags}
+    ln -s neurokaraoke $out/bin/neuro-karaoke-wrapper
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop player for neurokaraoke.com";
+    homepage = "https://neurokaraoke.com";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "neurokaraoke";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.semka612 ];
+  };
+})
