From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_libgit2:_1.9.7_=E2=86=92_2.0.0?=
Date: Mon, 21 Dec 2026 21:33:43 +0000
Message-ID: <605724.patch.64fb88a8a065@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/64fb88a8a065c2470891dc7aa3d84df40b47b052
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convco/package.nix    |  2 +-
 pkgs/by-name/gi/gitbutler/package.nix |  2 +-
 pkgs/by-name/li/libgit2/package.nix   | 13 ++-----------
 3 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/co/convco/package.nix b/pkgs/by-name/co/convco/package.nix
index 0169137fca5f..89b188c6d3ee 100644
--- a/pkgs/by-name/co/convco/package.nix
+++ b/pkgs/by-name/co/convco/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
-    (libgit2.override { withExperimentalSha256 = true; })
+    libgit2
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 2fa3e343f186..3d2bdcf9fdf6 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -96,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     aws-lc
-    (libgit2.override { withExperimentalSha256 = true; })
+    libgit2
     oniguruma
     openssl
     sqlite
diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 45f9c529e4bf..5463019f0531 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -17,13 +17,12 @@
   gitstatus,
   llhttp,
   withGssapi ? false,
-  withExperimentalSha256 ? false,
   krb5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
-  version = "1.9.7";
+  version = "2.0.0";
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
   strictDeps = true;
@@ -39,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libgit2";
     repo = "libgit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=";
+    hash = "sha256-LnQBAxITKT6aJsRVVaO1e1MOrKoTuOkFcl605bcCWoc=";
   };
 
   cmakeFlags = [
@@ -47,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUSE_HTTP_PARSER=llhttp"
     "-DUSE_SSH=ON"
     (lib.cmakeBool "USE_GSSAPI" withGssapi)
-    (lib.cmakeBool "EXPERIMENTAL_SHA256" withExperimentalSha256)
     "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
   ]
   ++ lib.optionals stdenv.hostPlatform.isWindows [
@@ -94,13 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  postInstall = lib.optionalString withExperimentalSha256 ''
-    # Downstream Rust bindings (git2-rs / git2-sys) expect experimental headers
-    # to be located at 'git2/experimental.h', but upstream libgit2 installs them
-    # into 'git2-experimental/' when EXPERIMENTAL_SHA256 is enabled.
-    ln -s git2-experimental $dev/include/git2
-  '';
-
   passthru.tests = lib.mapAttrs (_: v: v.override { libgit2 = finalAttrs.finalPackage; }) {
     inherit libgit2-glib;
     inherit (python3Packages) pygit2;
