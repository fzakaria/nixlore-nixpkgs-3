From: "socatlolmeow" <socatlol@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix formatting
Date: Sat, 26 Dec 2026 16:05:19 +0000
Message-ID: <607686.patch.375a8e4e7567@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686/commits/375a8e4e75675a4200cd4ce25096c4ebfdf81dfd
X-GitHub-Login: socatlolmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/driftmusic/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
index 4723294a4dad..1af57ff5bfee 100644
--- a/pkgs/by-name/dr/driftmusic/package.nix
+++ b/pkgs/by-name/dr/driftmusic/package.nix
@@ -1,4 +1,3 @@
-
 {
   lib,
   rustPlatform,
@@ -36,7 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/drift \
-      --prefix PATH : ${lib.makeBinPath [ mpv yt-dlp ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          mpv
+          yt-dlp
+        ]
+      }
 
     installShellCompletion --cmd drift \
       --bash <($out/bin/drift --completions bash) \
