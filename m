From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/88] rio: 0.5.32 -> 0.6.0
Date: Sun, 04 Oct 2026 18:44:14 +0000
Message-ID: <570239.patch.1de5d5d7b965@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/1de5d5d7b96541aed0e7f710585843227cb11480
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/raphamorim/rio/blob/v0.6.0/CHANGELOG.md

Set HOME for the check phase. The new screen::working_dir_error_tests
expect "~" to resolve to a directory that exists.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ri/rio/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index cfb7ef82829c..df4b3545db62 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -28,6 +28,7 @@
   withWayland ? !stdenv.hostPlatform.isDarwin,
   wayland,
   testers,
+  writableTmpDirAsHomeHook,
   rio,
 }:
 let
@@ -52,16 +53,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rio";
-  version = "0.5.32";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E6GlbcvPyGV6M3J081TVb7yUBXkKK96maYDHiuBQl4M=";
+    hash = "sha256-y6mnqus/bPNASg1fm+xqIOyevvWEMIz70pq5kt3jw/w=";
   };
 
-  cargoHash = "sha256-fwiQJKHJJ4JHcWmXFgq5yFUoXmqjQGqxLZaM1eAw92A=";
+  cargoHash = "sha256-XDIWB8/B1+7cRJU1MCiNkDvsVSoFIkxo24umUwZapes=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
@@ -112,6 +113,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=context::title::test::test_update_title"
   ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   postInstall = ''
     install -D -m 644 misc/rio.desktop -t $out/share/applications
     install -D -m 644 misc/com.rioterm.Rio.metainfo.xml -t $out/share/metainfo
