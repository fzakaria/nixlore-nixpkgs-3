From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidsfz: init at 0.4.2
Date: Mon, 14 Dec 2026 20:16:12 +0000
Message-ID: <602463.patch.11e2a550c577@nixpkgs.nixlore.dev>
In-Reply-To: <602463@nixpkgs.nixlore.dev>
References: <602463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602463/commits/11e2a550c577eaedd492434ee549d14715863f0b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/li/liquidsfz/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/li/liquidsfz/package.nix

diff --git a/pkgs/by-name/li/liquidsfz/package.nix b/pkgs/by-name/li/liquidsfz/package.nix
new file mode 100644
index 000000000000..f469ea5f1d48
--- /dev/null
+++ b/pkgs/by-name/li/liquidsfz/package.nix
@@ -0,0 +1,74 @@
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
+  libX11,
+  libXext,
+  libXrandr,
+  libXcursor,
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
+    libX11
+    libXext
+    libXrandr
+    libXcursor
+  ];
+
+  # upstream defaults to a static-only library
+  configureFlags = [
+    "--enable-shared"
+    "--disable-static"
+  ];
+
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
