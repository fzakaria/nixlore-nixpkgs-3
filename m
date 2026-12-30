From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nix-plugins: drop
Date: Wed, 30 Dec 2026 17:16:39 +0000
Message-ID: <609506.patch.2f24981a581e@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/2f24981a581e83891453be8b06a5f90330045887
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The are several reasons:

- The project provides pretty dubious value and is written against the C++ API that is actively
  changing. The packaging is not correct since plugins must be built separate for different variants
  of nixVersions instead of 2.34 (which is not ABI compatible with 2.35).
- Previous bumps to 2.34 and 2.35 haven't been merged and there hasn't been any activity at all.
---
 pkgs/by-name/ni/nix-plugins/package.nix | 55 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nix-plugins/package.nix

diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
deleted file mode 100644
index 31f18e04db61..000000000000
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
-  nixVersions,
-  nixComponents ? nixVersions.nixComponents_2_34,
-  cmake,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nix-plugins";
-  version = "16.0.1";
-
-  src = fetchFromGitHub {
-    owner = "shlevy";
-    repo = "nix-plugins";
-    rev = finalAttrs.version;
-    hash = "sha256-1P5oVXSx/hGK5MB2grxWtmqsKGtTEmT1XD5+NSsLFUw=";
-  };
-
-  patches = [
-    # nix 2.33 support, https://github.com/shlevy/nix-plugins/pull/25
-    (fetchpatch2 {
-      url = "https://github.com/shlevy/nix-plugins/commit/75b5f1d79923243759ddb8261df7d24df8ad2d5b.patch?full_index=1";
-      hash = "sha256-mt7Zy5N7/gPEAsaURUPhhI3vM8ML7wYMa6sGy5wie+o=";
-    })
-    # nix 2.34 support, https://github.com/shlevy/nix-plugins/pull/26
-    (fetchpatch2 {
-      url = "https://github.com/shlevy/nix-plugins/commit/51ab78357ab6eb1f382c3f64bdb8fbaf742d8dec.patch?full_index=1";
-      includes = [ "extra-builtins.cc" ];
-      hash = "sha256-/+fuq/OEDpOy2x6vMfSXfUqXn66r10CuD6ZOnZyk8Fc=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    nixComponents.nix-expr
-    nixComponents.nix-main
-    nixComponents.nix-store
-    nixComponents.nix-cmd
-  ];
-
-  meta = {
-    description = "Collection of miscellaneous plugins for the nix expression language";
-    homepage = "https://github.com/shlevy/nix-plugins";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bbf28a3921dc..aed208cfda9f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2093,6 +2093,7 @@ mapAliases {
   nix-ld-rs = throw "'nix-ld-rs' has been renamed to/replaced by 'nix-ld'"; # Converted to throw 2025-10-27
   nix-linter = throw "nix-linter has been removed as it was broken for 3 years and unmaintained upstream"; # Added 2025-09-06
   nix-plugin-pijul = throw "nix-plugin-pijul has been removed due to being discontinued"; # Added 2025-05-18
+  nix-plugins = throw "'nix-plugins' has been removed due to lack of timely maintenance"; # Added 2026-12-30
   nix_2_3 = throw "'nix_2_3' has been removed, because it was unmaintained and insecure."; # Converted to throw 2025-07-24
   nixbang = throw "'nixbang' has been removed because it was unmaintained upstream. Use nix-shell shebang instead'"; # Added 2026-07-02
   nixfmt-classic = throw "nixfmt-classic has been removed as it is deprecated and unmaintained."; # Converted to throw 2026-07-01
