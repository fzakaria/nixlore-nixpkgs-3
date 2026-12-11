From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] nextpnr-xilinx: drop
Date: Fri, 11 Dec 2026 15:23:45 +0000
Message-ID: <600851.patch.1eeccc5f6ba5@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/1eeccc5f6ba5695dd743cd7fc8ec17ce62288e88
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152345.Lqy_7dRo90LwdvL6r_wqhbrHCH1XQ12XXCaljapWHkw@z>

upstream is archived with this message:

> Archived — development continues in openXC7/nextpnr.
>
> Its himbaechel xilinx micro-architecture carries this fork's fixes (clocking, IO, BRAM, DSP) and is what the openXC7 toolchain now builds: the devshell's nextpnr-xilinx executable comes from that repository, through the flag-translating shim its CI ships.
>
> The last release of this line is 0.9.8. Before the archive, every open issue was either closed with a signpost or carried over to openXC7/nextpnr.
---
 pkgs/by-name/ne/nextpnr-xilinx/package.nix | 107 ---------------------
 pkgs/top-level/aliases.nix                 |   1 +
 2 files changed, 1 insertion(+), 107 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nextpnr-xilinx/package.nix

diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
deleted file mode 100644
index 44482a1aacbe..000000000000
--- a/pkgs/by-name/ne/nextpnr-xilinx/package.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  gitMinimal,
-  nix-update-script,
-  python312,
-  python312Packages,
-  eigen,
-  llvmPackages,
-}:
-
-let
-  prjxrayDb = fetchFromGitHub {
-    owner = "openxc7";
-    repo = "prjxray-db";
-    rev = "381966a746cb4cf4a7f854f0e53caa3bf74fbe62";
-    hash = "sha256-tQ1KfYj6kQq3fKBv6PAsqxm9btMNWFd5fT9UzOGMlkE=";
-  };
-
-  nextpnrXilinxMeta = fetchFromGitHub {
-    owner = "openxc7";
-    repo = "nextpnr-xilinx-meta";
-    rev = "491aefcc15be159efc8ad8bff2a1a4b93fe487fe";
-    hash = "sha256-oRVFPzdw9ctzT6iQ8YI3Q92LZTIlRPBZvJVjMqvDJQE=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nextpnr-xilinx";
-  version = "0.8.2-unstable-2026-03-13";
-
-  src = fetchFromGitHub {
-    owner = "openXC7";
-    repo = "nextpnr-xilinx";
-    rev = "96bb068afdb941e9292509a28b079c14c26ceca6";
-    hash = "sha256-l9V7glWRtt9NUAKV00zeacA4vyFjwhfxv3mfDEF4lgI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    gitMinimal
-    python312
-  ];
-
-  buildInputs = [
-    # Newer python fails with 'No version of Boost::Python 3.x could be found'
-    python312Packages.boost
-    python312
-    eigen
-  ]
-  ++ (lib.optional stdenv.cc.isClang llvmPackages.openmp);
-
-  cmakeFlags = [
-    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 finalAttrs.src.rev}"
-    "-DARCH=xilinx"
-    "-DBUILD_GUI=OFF"
-    "-DBUILD_TESTS=OFF"
-    "-DUSE_OPENMP=ON"
-  ];
-
-  postPatch = ''
-    # Boost.System is header-only in modern Boost; requiring the component fails
-    # with CMake's FindBoost in nixpkgs.
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "set(boost_libs filesystem thread program_options iostreams system)" \
-                     "set(boost_libs filesystem thread program_options iostreams)"
-
-    # GCC 15 requires explicit <cstdint> include for uint8_t in vendored json11.
-    substituteInPlace 3rdparty/json11/json11.cpp \
-      --replace-fail "#include <climits>" $'#include <climits>\n#include <cstdint>'
-
-    rm -rf xilinx/external/prjxray-db xilinx/external/nextpnr-xilinx-meta
-    ln -s ${prjxrayDb} xilinx/external/prjxray-db
-    ln -s ${nextpnrXilinxMeta} xilinx/external/nextpnr-xilinx-meta
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp nextpnr-xilinx bbasm $out/bin/
-
-    mkdir -p $out/share/nextpnr/external
-    ln -s ${prjxrayDb} $out/share/nextpnr/external/prjxray-db
-    cp -r ../xilinx/external/nextpnr-xilinx-meta $out/share/nextpnr/external/
-    cp -r ../xilinx/python $out/share/nextpnr/
-    cp ../xilinx/constids.inc $out/share/nextpnr/
-
-    runHook postInstall
-  '';
-
-  strictDeps = true;
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
-  meta = {
-    description = "Place and route tool for Xilinx 7-series FPGAs";
-    homepage = "https://github.com/openXC7/nextpnr-xilinx";
-    license = lib.licenses.isc;
-    mainProgram = "nextpnr-xilinx";
-    maintainers = with lib.maintainers; [ rcoeurjoly ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06e88e11dcae..a9f75b9118da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2035,6 +2035,7 @@ mapAliases {
     first on 26.05 because Nextcloud doesn't support upgrades across multiple major versions!
   "; # Added 2026-09-19
   nextcloud32Packages = throw "Nextcloud 32 is EOL!"; # Added 2026-09-19
+  nextpnr-xilinx = throw "'nextpnr-xilinx' is archived, development continues in nextpnr";
   nexusmods-app = throw ''
     nexusmods-app has been removed because nexusmods.app was discontinued upstream.
     It is recommended to switch to an actively maintained mod manager, such as amethyst-mod-manager.''; # Added 2026-12-08
