From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] deno: fix unit tests on rustc 1.100
Date: Fri, 11 Dec 2026 13:19:12 +0000
Message-ID: <600794.patch.386b6fe265cd@nixpkgs.nixlore.dev>
In-Reply-To: <600794@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794/commits/386b6fe265cdc1da9390103157409172c87568c9
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new rustc version breaks the unit tests by modifying error messages
and the output format. Skip the former and opt out of the latter until
upstream adapts the tests.

Assisted-by: opencode + claude opus 5.6
---
 pkgs/by-name/de/deno/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 673baf7ef327..e32c0457c98a 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -121,6 +121,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # de-vendor lcms2
   env.LCMS2_LIB_DIR = lib.makeLibraryPath [ lcms2 ];
 
+  # The tests locate `test_server` and `deno` relative to the test binary, which
+  # doesn't work with the new build directory layout of Cargo >= 1.100.
+  env.__CARGO_TEMPORARY_BUILD_DIR_NEW_LAYOUT_OPT_OUT = "1";
+
   # Don't run checks on hydra as they've been observed to be flakey for us and
   # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
   # We haven't reproduced it on local machines, could be related to doing other
@@ -217,6 +221,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # Causes SIGTRAP
     "--skip=external::tests::test_external_deref_after_take"
+
+    # Breaks on rustc version mismatch
+    "--skip=compile_tests::op2"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Expects specific shared libraries from macOS to be linked
