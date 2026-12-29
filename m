From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] bitwarden-directory-connector{,-cli}: reduce closure size
Date: Tue, 29 Dec 2026 09:56:27 +0000
Message-ID: <608865.patch.9229f60b80ed@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/9229f60b80ed5ca4622247591049b3b527f64023
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095627.gF25w-Gw_t43JL_rp9xaUHlSyyaLfkwcxQs2ZO8lI7w@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../bitwarden-directory-connector/default.nix     | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
index e45235fbd5cd..372e913afb8c 100644
--- a/pkgs/tools/security/bitwarden-directory-connector/default.nix
+++ b/pkgs/tools/security/bitwarden-directory-connector/default.nix
@@ -5,7 +5,7 @@
   electron,
   fetchFromGitHub,
   libsecret,
-  nodejs_24,
+  nodejs-slim_24,
   pkg-config,
   python3,
   rustc,
@@ -22,7 +22,7 @@ let
     buildNpmPackage (finalAttrs: {
       pname = name;
       version = "2026.6.1";
-      nodejs = nodejs_24;
+      nodejs = nodejs-slim_24;
 
       src = fetchFromGitHub {
         owner = "bitwarden";
@@ -42,6 +42,9 @@ let
 
         substituteInPlace electron-builder.json \
           --replace-fail '"afterSign": "scripts/notarize.mjs",' ""
+
+        substituteInPlace webpack.cli.mjs \
+          --replace-fail '"source-map"' false
       '';
 
       npmDepsFetcherVersion = 2;
@@ -73,6 +76,7 @@ let
 
       nativeBuildInputs = [
         cargo
+        finalAttrs.nodejs.npm
         (python3.withPackages (ps: with ps; [ setuptools ]))
         pkg-config
         rustc
@@ -99,14 +103,17 @@ in
     installPhase = ''
       runHook preInstall
 
+      rm -r native/target
+
       npm exec electron-builder -- \
         --dir \
         -c.electronDist=${electron.dist} \
         -c.electronVersion=${electron.version} \
+        -c.files='!node_modules/!(dc-native)/**' \
         -c.npmRebuild=false
 
       mkdir -p $out/share/bitwarden-directory-connector $out/bin
-      cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/bitwarden-directory-connector
+      cp -r dist/*-unpacked/resources $out/share/bitwarden-directory-connector
 
       makeWrapper ${lib.getExe electron} $out/bin/bitwarden-directory-connector \
         --add-flags $out/share/bitwarden-directory-connector/resources/app.asar \
@@ -125,7 +132,7 @@ in
       runHook preInstall
 
       mkdir -p $out/libexec/bitwarden-directory-connector
-      cp -R build-cli native node_modules $out/libexec/bitwarden-directory-connector
+      cp -R build-cli $out/libexec/bitwarden-directory-connector
 
       # needs to be wrapped with nodejs so that it can be executed
       chmod +x $out/libexec/bitwarden-directory-connector/build-cli/bwdc.js
