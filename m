From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: fix cross compiling
Date: Thu, 17 Dec 2026 03:32:17 +0000
Message-ID: <603495.patch.4ea91c084981@nixpkgs.nixlore.dev>
In-Reply-To: <603495@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495/commits/4ea91c0849815d040359f4500378f9913b067216
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that sqlx-macros builds a proc macro that needs
to link against the openssl and sqlite libraries on the build
platform. In order to do that, we need to supply these libraries
in depsBuildBuild and then set the correct PKG_CONFIG_PATH_xyz
environemnt variable so that pkgs-config-rs can find them.
---
 pkgs/by-name/at/atuin/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 50906ea2ed6f..a8bbfe40ce08 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -43,6 +43,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  depsBuildBuild = [
+    pkg-config
+    openssl
+    sqlite
+  ];
+
+  # Required when cross compiling because pkg-config-rs can't use PKG_CONFIG_PATH_FOR_BUILD directly:
+  # https://github.com/rust-lang/pkg-config-rs/issues/139
+  preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    export PKG_CONFIG_PATH_${lib.toLower stdenv.buildPlatform.rust.cargoEnvVarTarget}="$PKG_CONFIG_PATH_FOR_BUILD"
+  '';
+
   buildInputs = [
     openssl
     zstd
