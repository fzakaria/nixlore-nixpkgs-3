From: "Rob Cieri" <robertcieri2017@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glab-tui: add git to nativeCheckInputs
Date: Sun, 06 Dec 2026 02:24:18 +0000
Message-ID: <598174.patch.e463a9ccb3c3@nixpkgs.nixlore.dev>
In-Reply-To: <598174@nixpkgs.nixlore.dev>
References: <598174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598174/commits/e463a9ccb3c3740fc4aeee762817faf7e2a92f11
X-GitHub-Login: rcieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206022418.xfdWrJVp11bxIdu6Mh7tPXrCJ895bI8rXa89blaWUX0@z>

---
 pkgs/by-name/gl/glab-tui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/glab-tui/package.nix b/pkgs/by-name/gl/glab-tui/package.nix
index af25e37098e9..b02330a21127 100644
--- a/pkgs/by-name/gl/glab-tui/package.nix
+++ b/pkgs/by-name/gl/glab-tui/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   gh,
+  git,
   glab,
   lib,
   makeWrapper,
@@ -27,6 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
+  nativeCheckInputs = [
+    git
+  ];
+
   postInstall = ''
     wrapProgram $out/bin/glab-tui \
       --prefix PATH : ${
