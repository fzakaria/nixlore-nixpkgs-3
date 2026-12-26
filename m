From: "socatlolmeow" <socatlol@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] driftmusic: 1.7.0 -> 1.8.0
Date: Sat, 26 Dec 2026 16:05:17 +0000
Message-ID: <607686.patch.9cddd0593274@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686/commits/9cddd0593274e6de3779fe3f8a5049dffa1b1c57
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/driftmusic/package.nix | 30 ++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
index 8121e40aee23..183bb53c4fc7 100644
--- a/pkgs/by-name/dr/driftmusic/package.nix
+++ b/pkgs/by-name/dr/driftmusic/package.nix
@@ -3,26 +3,35 @@
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
+  installShellFiles,
+  pkg-config,
+  aws-lc,
   mpv,
   yt-dlp,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "driftmusic";
-  version = "1.7.0";
+  version = "1.8.0";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "socatlolmeow";
+    owner = "drift-hq";
     repo = "drift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GAKe6EFF5s3i5wkiCLddqxvliKN9IzHghlmpBnUGi5I=";
+    hash = "sha256-qmtLlb+4If/+UzHEKYoF3OvylyNonwTHnC039Q6ZHwI=";
   };
 
-  cargoHash = "sha256-otMU12RyrNCFNcyYox5EVjFLsXiZpbwIX8NXQWI6DIU=";
+  cargoHash = "sha256-z76gEWz1oFeQ7YSnhl6DJuSRSx90IAsY+nUGgmVZgKQ=";
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
 
   postInstall = ''
     wrapProgram $out/bin/drift \
@@ -32,11 +41,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
           yt-dlp
         ]
       }
+
+    installShellCompletion --cmd drift \
+      --bash <($out/bin/drift --completions bash) \
+      --zsh <($out/bin/drift --completions zsh) \
+      --fish <($out/bin/drift --completions fish) \
+      --powershell <($out/bin/drift --completions powershell)
   '';
+  
+  dontUseCargoParallelTests = true;
 
   meta = {
     description = "Music streaming client for YouTube Music with Vim keybinds";
-    homepage = "https://github.com/socatlolmeow/drift";
+    homepage = "https://github.com/drift-hq/drift";
+    changelog = "https://github.com/drift-hq/drift/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "drift";
     maintainers = with lib.maintainers; [ socat ];
