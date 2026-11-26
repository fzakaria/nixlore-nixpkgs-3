From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fireperf: init at 0.4.0
Date: Thu, 26 Nov 2026 00:22:44 +0000
Message-ID: <593361.patch.3f1591ec24e7@nixpkgs.nixlore.dev>
In-Reply-To: <593361@nixpkgs.nixlore.dev>
References: <593361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593361/commits/3f1591ec24e7c1eef3ee5fe0aece50e7dc08049e
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fireperf/package.nix | 74 ++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/fi/fireperf/package.nix

diff --git a/pkgs/by-name/fi/fireperf/package.nix b/pkgs/by-name/fi/fireperf/package.nix
new file mode 100644
index 000000000000..3a5f778d8d8e
--- /dev/null
+++ b/pkgs/by-name/fi/fireperf/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bash,
+  pkg-config,
+  ncurses,
+  intltool,
+  liburing,
+  asciidoc,
+  libxslt,
+  docbook-xsl-nons,
+  writeShellApplication,
+  curl,
+  gnugrep,
+  common-updater-scripts
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fireperf";
+  version = "0.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://source.ipfire.org/releases/fireperf/fireperf-${finalAttrs.version}.tar.xz";
+    hash = "sha256-u2PeTp2xPHLYGzv3l+6B1ruuCk+rRV9xINPHLWi1G4M=";
+  };
+
+  # zerocopy.sh is correctly patched by patchShebangs. However, its writes
+  # its own script - so, we have to patch the code that it uses to generate
+  # that script.
+  postPatch = ''
+    substituteInPlace tests/zerocopy.sh \
+      --replace-fail "#!/bin/bash" "#!${lib.getExe bash}"
+  '';
+
+  nativeBuildInputs = [
+    asciidoc
+    docbook-xsl-nons
+    intltool
+    libxslt
+    pkg-config
+  ];
+
+  buildInputs = [
+    liburing
+    ncurses
+  ];
+
+  doCheck = true;
+
+  # The standard nix-update-script doesn't work for this source. We just
+  # grep that page for the latest version since the latest version seems
+  # to come last on the page.
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-${finalAttrs.pname}";
+    runtimeInputs = [ curl gnugrep common-updater-scripts ];
+    text = ''
+      latest_version="$(curl https://source.ipfire.org/releases/fireperf/ | grep -Po 'fireperf-\K[0-9.]+(?=\.tar)' | tail -1)"
+      echo "$latest_version" >/dev/stderr
+      update-source-version fireperf "$latest_version"
+    '';
+  });
+
+  meta = {
+    description = "Find out what your network can really take - and what is in between";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dagenix ];
+    platforms = lib.platforms.linux;
+    homepage = "https://www.ipfire.org/fireperf";
+    downloadPage = "https://source.ipfire.org/releases/fireperf/";
+  };
+})
