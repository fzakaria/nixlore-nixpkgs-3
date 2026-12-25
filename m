From: "qacow37" <147836833+qacow37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cord-nvim: add patch for upstream fix
Date: Fri, 25 Dec 2026 16:48:47 +0000
Message-ID: <607293.patch.a911229f8794@nixpkgs.nixlore.dev>
In-Reply-To: <607293@nixpkgs.nixlore.dev>
References: <607293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607293/commits/a911229f8794bbafddafc0320a9b690efc0e019e
X-GitHub-Login: qacow37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug was already fixed upstream in this [PR](https://github.com/vyfor/cord.nvim/pull/365).

I added the patch because there is currently no release
for vimPlugins.cord-nvim to fix the build error.
---
 .../cord-nvim/cord-nvim-unreachable.patch     | 24 +++++++++++++++++++
 .../non-generated/cord-nvim/default.nix       |  8 +++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/cord-nvim-unreachable.patch

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/cord-nvim-unreachable.patch b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/cord-nvim-unreachable.patch
new file mode 100644
index 000000000000..141f364a7ff7
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/cord-nvim-unreachable.patch
@@ -0,0 +1,24 @@
+diff --git a/src/error.rs b/src/error.rs
+index ca70bc3..e9929e8 100644
+--- a/src/error.rs
++++ b/src/error.rs
+@@ -1,6 +1,5 @@
+ use std::error::Error;
+ use std::num::ParseIntError;
+-use std::string::ParseError;
+ use std::{fmt, io};
+ 
+ use crate::cli::error::CliError;
+@@ -71,12 +70,6 @@ impl From<io::Error> for CordError {
+     }
+ }
+ 
+-impl From<ParseError> for CordError {
+-    fn from(err: ParseError) -> Self {
+-        Self::new(CordErrorKind::Parse, err)
+-    }
+-}
+-
+ impl From<ParseIntError> for CordError {
+     fn from(err: ParseIntError) -> Self {
+         Self::new(CordErrorKind::Parse, err)
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index a9e5e0920846..e734f4ad700e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -26,6 +26,14 @@ let
         --replace-fail "2.3.13" "${version}"
     '';
 
+    # Temporary patch for this PR:
+    # `https://github.com/vyfor/cord.nvim/pull/365`
+    #
+    # Should be dropped on next release.
+    patches = [
+      ./cord-nvim-unreachable.patch
+    ];
+
     cargoHash = "sha256-f2bYDfWFfOm2H4iy0FS4g3NFW7uTB5/1CE7AQSr5llM=";
 
     # cord depends on nightly features
