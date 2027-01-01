From: "qacow37" <147836833+qacow37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cord-nvim: 2.3.29 -> 2.3.30
Date: Fri, 01 Jan 2027 12:08:34 +0000
Message-ID: <610125.patch.56744f71ec1e@nixpkgs.nixlore.dev>
In-Reply-To: <610125@nixpkgs.nixlore.dev>
References: <610125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610125/commits/56744f71ec1e8d7b3fa097e48bda344a460c5dcd
X-GitHub-Login: qacow37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vyfor/cord.nvim/releases/tag/v2.3.30

Removed temporary patch fixing build error because of
From<ParseError> impl.
---
 .../plugins/non-generated/cord-nvim/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index 98d49b767a2a..b95b5121f84f 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -1,19 +1,18 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   rustPlatform,
   versionCheckHook,
   nix-update-script,
   vimUtils,
 }:
 let
-  version = "2.3.29";
+  version = "2.3.30";
   src = fetchFromGitHub {
     owner = "vyfor";
     repo = "cord.nvim";
     tag = "v${version}";
-    hash = "sha256-zQNkfw3YrEvs9JMgC5UnVE09S/bCIRT+R1j4KaAA0Kc=";
+    hash = "sha256-tfD6CBn/0DrKnrbdKNtxLIUBkXkijQLRWVnmLHS1XNg=";
   };
   cord-server = rustPlatform.buildRustPackage {
     pname = "cord";
@@ -27,17 +26,7 @@ let
         --replace-fail "2.3.13" "${version}"
     '';
 
-    patches = [
-      # fix: build error because of From<ParseError> impl
-      # https://github.com/vyfor/cord.nvim/pull/365
-      # Remove on next release
-      (fetchpatch {
-        url = "https://github.com/vyfor/cord.nvim/commit/f76c0b5673ce4ef32bf8ca52974ae7f3a98b6948.patch";
-        hash = "sha256-L0Fy1ZQ5i9CxlpkzCdYLd994RkMMA0vY/mzcMat6diU=";
-      })
-    ];
-
-    cargoHash = "sha256-f2bYDfWFfOm2H4iy0FS4g3NFW7uTB5/1CE7AQSr5llM=";
+    cargoHash = "sha256-MXKCHaRU3BYQE9+TJOiwQY+oN27Hz78ot5xr/KpcOsw=";
 
     # cord depends on nightly features
     env.RUSTC_BOOTSTRAP = 1;
