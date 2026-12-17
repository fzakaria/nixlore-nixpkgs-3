From: "Philipp Jungkamp" <philipp@jungkamp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kakoune: Run whole kakoune test suite
Date: Thu, 17 Dec 2026 18:57:57 +0000
Message-ID: <603884.patch.2262d7eacfdd@nixpkgs.nixlore.dev>
In-Reply-To: <603884@nixpkgs.nixlore.dev>
References: <603884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603884/commits/2262d7eacfdd0e132390992b33662e5931049902
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index c261ec8c3a6d..78621338482a 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  glibcLocalesUtf8,
   fetchFromGitHub,
 }:
 
@@ -27,10 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/kak -ui json -e "kill 0"
-  '';
+  doCheck = true;
+  preCheck = "export LC_ALL=en_US.UTF-8";
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isGnu [ glibcLocalesUtf8 ];
 
   postInstall = ''
     # make share/kak/autoload a directory, so we can use symlinkJoin with plugins
