From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulsion: remove
Date: Tue, 29 Dec 2026 13:55:34 +0000
Message-ID: <608938.patch.8274ea6ebf7f@nixpkgs.nixlore.dev>
In-Reply-To: <608938@nixpkgs.nixlore.dev>
References: <608938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608938/commits/8274ea6ebf7fd8c2645e02cc73f31a709e3466e5
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it doesn't build anymore and has been discontinued upstream
---
 pkgs/by-name/em/emulsion/package.nix | 69 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/em/emulsion/package.nix

diff --git a/pkgs/by-name/em/emulsion/package.nix b/pkgs/by-name/em/emulsion/package.nix
deleted file mode 100644
index 9664ba732692..000000000000
--- a/pkgs/by-name/em/emulsion/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
-  makeWrapper,
-  pkg-config,
-  python3,
-  libGL,
-  libx11,
-  libxcursor,
-  libxi,
-  libxrandr,
-  libxxf86vm,
-  libxcb,
-  libxkbcommon,
-  wayland,
-}:
-let
-  rpathLibs = [
-    libGL
-    libx11
-    libxcursor
-    libxi
-    libxrandr
-    libxxf86vm
-    libxcb
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libxkbcommon
-    wayland
-  ];
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "emulsion";
-  version = "12.3";
-
-  src = fetchFromGitHub {
-    owner = "ArturKovacs";
-    repo = "emulsion";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+C4YB5usNKfNydyEyIvaScnjK0h/PKN1x8gnt7Lz2kQ=";
-  };
-
-  cargoHash = "sha256-i+lSUSgq98iT9OzsdkZgRidLszc6mJJA1b1Jfq+yk5s=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-    pkg-config
-    python3
-  ];
-
-  buildInputs = rpathLibs;
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/emulsion
-  '';
-
-  meta = {
-    description = "Fast and minimalistic image viewer";
-    homepage = "https://arturkovacs.github.io/emulsion-website/";
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.mit;
-    mainProgram = "emulsion";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c1d9ef6ae8c9..7881b2651e5d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -886,6 +886,7 @@ mapAliases {
   EmptyEpsilon = throw "'EmptyEpsilon' has been renamed to/replaced by 'empty-epsilon'"; # Converted to throw 2025-10-27
   emulationstation = throw "emulationstation was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   emulationstation-de = throw "emulationstation-de was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
+  emulsion = throw "'emulsion' has been removed as it was marked discontinued upstream"; # Added 2026-12-29
   encfs = throw "'encfs' has been removed as it depends on fuse2, which is deprecated"; # Added 2026-05-05
   enchant2 = warnAlias "'enchant2' has been renamed to 'enchant_2'" enchant_2; # Added 2026-01-14
   encodings = font-encodings; # Added 2026-01-19
