From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidsfz: init at 0.4.2
Date: Mon, 14 Dec 2026 20:16:12 +0000
Message-ID: <602463.patch.1459207401d2@nixpkgs.nixlore.dev>
In-Reply-To: <602463@nixpkgs.nixlore.dev>
References: <602463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602463/commits/1459207401d2c7bd7cb11c37b7bfe78c74793411
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/liquidsfz/package.nix | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/li/liquidsfz/package.nix

diff --git a/pkgs/by-name/li/liquidsfz/package.nix b/pkgs/by-name/li/liquidsfz/package.nix
new file mode 100644
index 000000000000..86eb86b90bfd
--- /dev/null
+++ b/pkgs/by-name/li/liquidsfz/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  xz,
+  libsndfile,
+  libjack2,
+  readline,
+  lv2,
+  libGL,
+  libx11,
+  libxext,
+  libxrandr,
+  libxcursor,
+  zenity,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liquidsfz";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "swesterfeld";
+    repo = "liquidsfz";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-5fBz4qM1YfH34/sYGiluV2KeCMdi4zjlPwNAajnD+Zw=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # The LV2 UI looks for its file dialog helpers in /usr/bin.
+  # Ship zenity; kdialog (preferred under Plasma) and yad are used if installed system-wide.
+  postPatch = ''
+    substituteInPlace lv2/filedialog.cc \
+      --replace-fail '"/usr/bin/zenity"' '"${lib.getExe zenity}"' \
+      --replace-fail '"/usr/bin/kdialog"' '"/run/current-system/sw/bin/kdialog"' \
+      --replace-fail '"/usr/bin/yad"' '"/run/current-system/sw/bin/yad"'
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    xz
+  ];
+
+  buildInputs = [
+    libsndfile
+    libjack2
+    readline
+    lv2
+    libGL
+    libx11
+    libxext
+    libxrandr
+    libxcursor
+  ];
+
+  # upstream defaults to a static-only library
+  configureFlags = [
+    "--enable-shared"
+    "--disable-static"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sampler library and JACK/LV2 sampler for the SFZ format";
+    homepage = "https://github.com/swesterfeld/liquidsfz";
+    changelog = "https://github.com/swesterfeld/liquidsfz/blob/${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ eymeric ];
+    mainProgram = "liquidsfz";
+    platforms = lib.platforms.linux;
+  };
+})
