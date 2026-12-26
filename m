From: "socatlolmeow" <socatlol@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postInstall: install shell completions
Date: Sat, 26 Dec 2026 16:05:18 +0000
Message-ID: <607686.patch.0cf828f10d1e@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686/commits/0cf828f10d1e1b1df9055f686494213a220c7bbf
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226160518.1iadQ2R52VVVKV3Q5oGebLZFRtvW8h_HMivUbcQ0rMk@z>

---
 pkgs/by-name/dr/driftmusic/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
index c9b6b611cbff..4723294a4dad 100644
--- a/pkgs/by-name/dr/driftmusic/package.nix
+++ b/pkgs/by-name/dr/driftmusic/package.nix
@@ -1,8 +1,10 @@
+
 {
   lib,
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
+  installShellFiles,
   pkg-config,
   aws-lc,
   mpv,
@@ -26,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
+    installShellFiles
     pkg-config
   ];
 
@@ -33,12 +36,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/drift \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          mpv
-          yt-dlp
-        ]
-      }
+      --prefix PATH : ${lib.makeBinPath [ mpv yt-dlp ]}
+
+    installShellCompletion --cmd drift \
+      --bash <($out/bin/drift --completions bash) \
+      --zsh <($out/bin/drift --completions zsh) \
+      --fish <($out/bin/drift --completions fish)
   '';
 
   meta = {
