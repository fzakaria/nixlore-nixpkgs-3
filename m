From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mesaflash: init at 3.4.9-unstable-2025-08-10
Date: Sat, 25 Apr 2026 13:03:10 +0000
Message-ID: <513364.patch.d48a01a23cd1@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364/commits/d48a01a23cd1dc509d1a2f7a510153bbf6e1ebba
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425130310.AXICNSqyRlHmD5a2B_IWZFvGbXGICrfzri1qw2p4FW8@z>

This is small CLI utility to interface with MESA IO cards for LinuxCNC.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/me/mesaflash/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/me/mesaflash/package.nix

diff --git a/pkgs/by-name/me/mesaflash/package.nix b/pkgs/by-name/me/mesaflash/package.nix
new file mode 100644
index 000000000000..fbd6c83c46f7
--- /dev/null
+++ b/pkgs/by-name/me/mesaflash/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libmd,
+  pciutils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "mesaflash";
+  # The latest release doesn't work with the 7i76EU
+  version = "3.4.9-unstable-2025-08-10";
+
+  src = fetchFromGitHub {
+    owner = "LinuxCNC";
+    repo = "mesaflash";
+    rev = "26bdc39f250db327237828f4c54ff2943f1193f9";
+    hash = "sha256-Wu9FisTH5+eDGiyyJuLkwZ0iL30lGmYT0I4KKRjHieQ=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    libmd
+    pciutils
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.strings.concatStringsSep " " [
+    # the makefile uses `-o0`, which doesn't work with fortify hardening
+    "-O1"
+
+    # bitfile.c ignores return value of `fgets`
+    "-Wno-error=unused-result"
+  ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "OWNERSHIP=" # defaults to root, which fails as the Nix builder doesn't run as root
+  ];
+
+  meta = {
+    description = "Configuration and diagnostic tool for Mesa Electronics PCI(E)/ETH/EPP/USB/SPI boards";
+    homepage = "https://github.com/LinuxCNC/mesaflash";
+    mainProgram = "mesaflash";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ wucke13 ];
+    platforms = lib.platforms.linux;
+  };
+})
