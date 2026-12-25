From: "qacow37" <147836833+qacow37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cord-nvim: add patch for upstream fix
Date: Fri, 25 Dec 2026 16:48:47 +0000
Message-ID: <607293.patch.1862c0691513@nixpkgs.nixlore.dev>
In-Reply-To: <607293@nixpkgs.nixlore.dev>
References: <607293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607293/commits/1862c0691513b2c676d1fd1f41f2905e400b881c
X-GitHub-Login: qacow37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug was already fixed upstream in this [PR](vyfor/cord.nvim#365).

I added the patch because there is currently no release
for vimPlugins.cord-nvim to fix the build error.
---
 .../vim/plugins/non-generated/cord-nvim/default.nix   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index a9e5e0920846..98d49b767a2a 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   versionCheckHook,
   nix-update-script,
@@ -26,6 +27,16 @@ let
         --replace-fail "2.3.13" "${version}"
     '';
 
+    patches = [
+      # fix: build error because of From<ParseError> impl
+      # https://github.com/vyfor/cord.nvim/pull/365
+      # Remove on next release
+      (fetchpatch {
+        url = "https://github.com/vyfor/cord.nvim/commit/f76c0b5673ce4ef32bf8ca52974ae7f3a98b6948.patch";
+        hash = "sha256-L0Fy1ZQ5i9CxlpkzCdYLd994RkMMA0vY/mzcMat6diU=";
+      })
+    ];
+
     cargoHash = "sha256-f2bYDfWFfOm2H4iy0FS4g3NFW7uTB5/1CE7AQSr5llM=";
 
     # cord depends on nightly features
