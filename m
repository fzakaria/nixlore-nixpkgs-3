From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nori, nori-cli: init at 0.8.0
Date: Mon, 09 Nov 2026 19:16:51 +0000
Message-ID: <585652.patch.9c7c0ebb61e9@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/9c7c0ebb61e913a5397dc4fbe656b9acaa417a4e
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191651.nc_LLh_qsKf6zAC5Jf3rDxNlwdhdQAQrPJ0wDeEPcRo@z>

Add Nori Desktop and its terminal client from the official Linux release artifacts. Include the maintainer entry and update scripts for future release updates.

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix      |  5 ++
 pkgs/by-name/no/nori-cli/package.nix | 76 ++++++++++++++++++++++++++++
 pkgs/by-name/no/nori/package.nix     | 44 ++++++++++++++++
 3 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/no/nori-cli/package.nix
 create mode 100644 pkgs/by-name/no/nori/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 15df498c74e2..8c1c13c9e19c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14571,6 +14571,11 @@
     githubId = 810075;
     name = "Juan Rodal";
   };
+  juanqp07 = {
+    name = "JuanQ";
+    github = "juanqp07";
+    githubId = 87898162;
+  };
   juboba = {
     email = "juboba@gmail.com";
     github = "juboba";
diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
new file mode 100644
index 000000000000..41a3bd84366f
--- /dev/null
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -0,0 +1,76 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, gnutar
+, gzip
+, buildFHSEnv
+, appimageTools
+, alsa-lib
+, webkitgtk_4_1
+, cacert
+, nix-update-script
+}:
+
+let
+  pname = "nori-cli";
+  version = "0.8.0";
+
+  src = fetchurl {
+    url = "https://github.com/norifm/nori/releases/download/v${version}/nori-cli-${version}-linux-x86_64.tar.gz";
+    hash = "sha256-lc7VlWSjBM/EHO2HcAkkreBaJFvJwy3ymhDdxbUt+kk=";
+  };
+
+  unpacked = stdenvNoCC.mkDerivation {
+    pname = "nori-cli-unpacked";
+    inherit version src;
+
+    dontUnpack = true;
+    nativeBuildInputs = [ gnutar gzip ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$TMPDIR/nori-cli" "$out/bin"
+      tar -xzf "$src" -C "$TMPDIR/nori-cli"
+
+      binary="$(find "$TMPDIR/nori-cli" -type f -name nori-cli -print -quit)"
+      test -n "$binary"
+      install -m755 "$binary" "$out/bin/nori-cli"
+
+      runHook postInstall
+    '';
+  };
+
+  fhsDefaults = appimageTools.defaultFhsEnvArgs;
+in
+buildFHSEnv (fhsDefaults // {
+  inherit pname version;
+
+  executableName = "nori-cli";
+  runScript = "${unpacked}/bin/nori-cli";
+
+  # The CLI uses CPAL/ALSA for audio and WebKitGTK for provider sign-in.
+  targetPkgs = pkgs:
+    fhsDefaults.targetPkgs pkgs
+    ++ (with pkgs; [
+      alsa-lib
+      webkitgtk_4_1
+    ]);
+
+  profile = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    maintainers = with lib.maintainers; [ juanqp07 ];
+    description = "Nori terminal music player for Navidrome, Subsonic and YouTube Music";
+    homepage = "https://norifm.com/";
+    changelog = "https://github.com/norifm/nori/releases/tag/v${version}";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "nori-cli";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
new file mode 100644
index 000000000000..f5580c711153
--- /dev/null
+++ b/pkgs/by-name/no/nori/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, appimageTools
+, fetchurl
+, nix-update-script
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "nori";
+  version = "0.8.0";
+
+  src = fetchurl {
+    url = "https://github.com/norifm/nori/releases/download/v${finalAttrs.version}/nori-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
+    hash = "sha256-6Es8SDpk3tMDTUZIvzwhnNi4CdH+atMxYi08DnJrv+4=";
+  };
+
+  # Nori's sign-in window uses the host WebKitGTK; it is intentionally not
+  # bundled in the upstream AppImage.
+  extraPkgs = pkgs: [
+    pkgs.webkitgtk_4_1
+  ];
+
+  extraInstallCommands = ''
+    install -Dm444 "${finalAttrs.contents}/dev.nori.desktop.desktop" \
+      "$out/share/applications/dev.nori.desktop.desktop"
+    substituteInPlace "$out/share/applications/dev.nori.desktop.desktop" \
+      --replace-fail 'Exec=nori-desktop' 'Exec=nori'
+
+    install -Dm444 "${finalAttrs.contents}/nori.png" \
+      "$out/share/icons/hicolor/512x512/apps/nori.png"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    maintainers = with lib.maintainers; [ juanqp07 ];
+    description = "Music player for Navidrome, Subsonic and YouTube Music";
+    homepage = "https://norifm.com/";
+    changelog = "https://github.com/norifm/nori/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "nori";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
