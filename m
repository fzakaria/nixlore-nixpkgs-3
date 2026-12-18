From: "socatlolmeow" <socatlol@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] driftmusic: 1.7.0 -> 1.8.0
Date: Fri, 18 Dec 2026 17:01:56 +0000
Message-ID: <604307.patch.f5a32d1b0393@nixpkgs.nixlore.dev>
In-Reply-To: <604307@nixpkgs.nixlore.dev>
References: <604307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604307/commits/f5a32d1b03933afb2e9834b0442160f1e1a9b94d
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/driftmusic/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
index 8121e40aee23..c9b6b611cbff 100644
--- a/pkgs/by-name/dr/driftmusic/package.nix
+++ b/pkgs/by-name/dr/driftmusic/package.nix
@@ -3,26 +3,33 @@
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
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
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
 
   postInstall = ''
     wrapProgram $out/bin/drift \
@@ -36,7 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Music streaming client for YouTube Music with Vim keybinds";
-    homepage = "https://github.com/socatlolmeow/drift";
+    homepage = "https://github.com/drift-hq/drift";
+    changelog = "https://github.com/drift-hq/drift/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "drift";
     maintainers = with lib.maintainers; [ socat ];
