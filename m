From: "CraigWatt" <87949406+CraigWatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dvdnavtex: init at 0.4.0
Date: Thu, 31 Dec 2026 20:10:00 +0000
Message-ID: <609935.patch.1820b022454d@nixpkgs.nixlore.dev>
In-Reply-To: <609935@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935/commits/1820b022454de8acc6152cd4f88762197127366d
X-GitHub-Login: CraigWatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231201000.-qXehfQWkMdjox2xp7XGFN9ZjDP2ARC4a74XIoFmGC0@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/dv/dvdnavtex/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/dv/dvdnavtex/package.nix

diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
new file mode 100644
index 000000000000..8dc5949393d1
--- /dev/null
+++ b/pkgs/by-name/dv/dvdnavtex/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libdvdread,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dvdnavtex";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "CraigWatt";
+    repo = "dvdnavtex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SsISVM6tUAursWxcxG8BmwUwJoAhKL3BYfoyTjeTXz0=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libdvdread ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "PREFIX=$(out)"
+  ];
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    test "$("$out/bin/dvdnavtex" --version)" = "dvdnavtex ${finalAttrs.version}"
+    "$out/bin/dvdnavtex" --help | grep -F 'DVD_DIRECTORY'
+    test -s "$out/share/man/man1/dvdnavtex.1" || test -s "$out/share/man/man1/dvdnavtex.1.gz"
+    mkdir empty
+    if "$out/bin/dvdnavtex" empty > log 2>&1; then
+      exit 1
+    fi
+    grep -F 'Cannot read DVD title table' log
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Extract DVD-Video titles as VOB files and count navigation packets";
+    homepage = "https://github.com/CraigWatt/dvdnavtex";
+    changelog = "https://github.com/CraigWatt/dvdnavtex/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.CraigWatt ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "dvdnavtex";
+  };
+})
