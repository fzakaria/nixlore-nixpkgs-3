From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] macdylibbundler: modernize
Date: Tue, 15 Dec 2026 20:08:12 +0000
Message-ID: <602932.patch.2a35f38bbb0c@nixpkgs.nixlore.dev>
In-Reply-To: <602932@nixpkgs.nixlore.dev>
References: <602932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602932/commits/2a35f38bbb0ce470c676059635cd189127df2dd0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/macdylibbundler/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/macdylibbundler/package.nix b/pkgs/by-name/ma/macdylibbundler/package.nix
index bfeaef9a6bbc..4457307912d5 100644
--- a/pkgs/by-name/ma/macdylibbundler/package.nix
+++ b/pkgs/by-name/ma/macdylibbundler/package.nix
@@ -4,19 +4,23 @@
   makeWrapper,
   fetchFromGitHub,
   cctools,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "macdylibbundler";
   version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "auriamg";
     repo = "macdylibbundler";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-bVNrgJlEHeF7XwOwg8DlOvSzn6m6dw9us8CSOJr/Ivc=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   makeFlags = [ "PREFIX=$(out)" ];
@@ -26,6 +30,12 @@ stdenv.mkDerivation rec {
       --prefix PATH ":" "${cctools}/bin"
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utility to ease bundling libraries into executables for OSX";
     longDescription = ''
@@ -40,6 +50,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     maintainers = [ lib.maintainers.nomeata ];
-
+    mainProgram = "dylibbundler";
   };
-}
+})
