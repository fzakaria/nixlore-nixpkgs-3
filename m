From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] libtorrent-rasterbar-1_2_x: drop
Date: Fri, 11 Dec 2026 15:23:44 +0000
Message-ID: <600851.patch.a2f8a96f94fe@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/a2f8a96f94fe2906ffe7de532252b7e2dc28b169
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152344.VtlRtUstZ9q8KSMc30oZAI2FgWtEptqs3UyRdDyeE4o@z>

leaf package with no maintainer and a v2 which seems used instead.

And I can't get it work with split boost / boost-python
---
 .../li/libtorrent-rasterbar-1_2_x/package.nix | 104 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
deleted file mode 100644
index 31257990f36d..000000000000
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  autoreconfHook,
-  zlib,
-  boost186,
-  openssl,
-  python311,
-  libiconv,
-  ncurses,
-  boost-build,
-}:
-
-let
-  version = "1.2.19";
-
-  # Make sure we override python, so the correct version is chosen
-  # for the bindings, if overridden
-  boostPython = boost186.override (_: {
-    enablePython = true;
-    python = python311;
-    enableStatic = true;
-    enableShared = false;
-    enableSingleThreaded = false;
-    enableMultiThreaded = true;
-    # So that libraries will be named like 'libboost_system.a' instead
-    # of 'libboost_system-x64.a'.
-    taggedLayout = false;
-  });
-
-  opensslStatic = openssl.override (_: {
-    static = true;
-  });
-
-in
-stdenv.mkDerivation {
-  pname = "libtorrent-rasterbar";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "arvidn";
-    repo = "libtorrent";
-    rev = "v${version}";
-    hash = "sha256-HkpaOCBL+0Kc7M9DmnW2dUGC+b60a7n5n3i1SyRfkb4=";
-  };
-
-  enableParallelBuilding = true;
-
-  env.SETUPTOOLS_USE_DISTUTILS = "stdlib";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    boost-build
-    pkg-config
-    python311.pkgs.setuptools
-  ];
-
-  buildInputs = [
-    boostPython
-    opensslStatic
-    zlib
-    python311
-    libiconv
-    ncurses
-  ];
-
-  preAutoreconf = ''
-    mkdir -p build-aux
-    cp m4/config.rpath build-aux
-  '';
-
-  preConfigure = ''
-    configureFlagsArray+=('PYTHON_INSTALL_PARAMS=--prefix=$(DESTDIR)$(prefix) --single-version-externally-managed --record=installed-files.txt')
-  '';
-
-  postInstall = ''
-    moveToOutput "include" "$dev"
-    moveToOutput "lib/${python311.libPrefix}" "$python"
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-    "python"
-  ];
-
-  configureFlags = [
-    "--enable-python-binding"
-    "--with-libiconv=yes"
-    "--with-boost=${boostPython.dev}"
-    "--with-boost-libdir=${boostPython.out}/lib"
-  ];
-
-  meta = {
-    homepage = "https://libtorrent.org/";
-    description = "C++ BitTorrent implementation focusing on efficiency and scalability";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..06e88e11dcae 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1602,6 +1602,7 @@ mapAliases {
   libtensorflow-bin = throw "'libtensorflow-bin' has been removed as it was broken for years and unmaintained"; # Converted to throw 2025-10-27
   libtool_1_5 = throw "'libtool_1_5' has been removed in favor of 'libtool'"; # Added 2026-09-22
   libtorrent = throw "'libtorrent' has been renamed to 'libtorrent-rakshasa' for clearer distinction from 'libtorrent-rasterbar'"; # Added 2025-09-10
+  libtorrent-rasterbar-1_2_x = throw "'libtorrent-rasterbar-1_2_x' has been removed"; # Added 2026-12-22
   libtransmission = throw "libtransmission_3 has been removed in favour of libtransmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Converted to throw 2025-10-26
   libtransmission_3 = throw "libtransmission_3 has been removed in favour of libtransmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Converted to throw 2025-10-26
   libubox-wolfssl = throw "'libubox-wolfssl' has been removed, use 'libubox' or 'libubox-mbedtls'"; # Added 2026-03-29
