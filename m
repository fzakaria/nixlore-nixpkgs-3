From: "sterfield" <sterfield@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq_2: fix CLI failing to start db worker
Date: Wed, 30 Dec 2026 21:05:09 +0000
Message-ID: <609573.patch.3c4401776136@nixpkgs.nixlore.dev>
In-Reply-To: <609573@nixpkgs.nixlore.dev>
References: <609573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609573/commits/3c4401776136e732a7f8ded8e9aa4202d270d951
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/lo/logseq_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/logseq_2/package.nix b/pkgs/by-name/lo/logseq_2/package.nix
index 6077234cd3c6..ed9971f479ad 100644
--- a/pkgs/by-name/lo/logseq_2/package.nix
+++ b/pkgs/by-name/lo/logseq_2/package.nix
@@ -255,7 +255,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${lib.getExe electron} $out/bin/logseq \
       --set ELECTRON_RUN_AS_NODE 1 \
-      --add-flag "$out/share/logseq/resources/app.asar/logseq-cli.js"
+      --add-flag "$out/share/logseq/resources/app.asar/js/logseq-cli.js"
 
     remove-references-to -t ${nodejs-slim} "$out/share/logseq/resources/app.asar"
   ''
@@ -267,7 +267,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper "$out/Applications/Logseq.app/Contents/MacOS/Logseq" "$out/bin/logseq" \
       --set ELECTRON_RUN_AS_NODE 1 \
-      --add-flag "$out/Applications/Logseq.app/Contents/Resources/app.asar/logseq-cli.js"
+      --add-flag "$out/Applications/Logseq.app/Contents/Resources/app.asar/js/logseq-cli.js"
 
     remove-references-to -t ${nodejs-slim} "$out/Applications/Logseq.app/Contents/Resources/app.asar"
   ''
