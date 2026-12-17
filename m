From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: fix cross compiling
Date: Thu, 17 Dec 2026 03:32:17 +0000
Message-ID: <603495.patch.ebf5db3ae275@nixpkgs.nixlore.dev>
In-Reply-To: <603495@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495/commits/ebf5db3ae2757778a1612035c2503495d51171c7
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
 pkgs/by-name/at/atuin/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 50906ea2ed6f..76da4f3a67e7 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -43,6 +43,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
+  depsBuildBuild = [
+    pkg-config
+    openssl
+    sqlite
+  ];
+
+  # Required when cross compiling because of pkg-config-rs issue
+  # https://github.com/rust-lang/pkg-config-rs/issues/139
+  env.HOST_PKG_CONFIG = "pkg-config";
+
   buildInputs = [
     openssl
     zstd
