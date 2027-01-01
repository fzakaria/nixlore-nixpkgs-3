From: "Olaoluwa Mustapha" <37044906+OlaoluwaM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore(protonmail-desktop): Update desktop app to v1.17.0
Date: Fri, 01 Jan 2027 03:48:06 +0000
Message-ID: <610041.patch.fd4ad9a55206@nixpkgs.nixlore.dev>
In-Reply-To: <610041@nixpkgs.nixlore.dev>
References: <610041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610041/commits/fd4ad9a552066ebb65e03f8b6a7bafeca9149570
X-GitHub-Login: OlaoluwaM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonmail-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 6b1bfe239da4..f5aaeb0f2b30 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -10,9 +10,9 @@
 }:
 let
   mainProgram = "proton-mail";
-  version = "1.16.1";
-  linuxHash = "sha256-rM7M2dOMJoTwRXsIKJpKTbXO+GiODQw3G6d+YxI5wZ4=";
-  darwinHash = "sha256-nmkm1txsbKpUBPtLTpjZShK6MrIgGzPpOO9G+LtAvuk=";
+  version = "1.17.0";
+  linuxHash = "sha256-C2bo4l62bLzl1+iILG7rgpZ2BoGV3285Jd9eTOFSpgc=";
+  darwinHash = "sha256-QtL1Yf6J5aAoCtjCgBnXGPrErIWxk+mfloGrAug4d9o=";
 in
 stdenv.mkDerivation {
   pname = "protonmail-desktop";
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
   preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     asar extract usr/lib/proton-mail/resources/app.asar tmp
     rm usr/lib/proton-mail/resources/app.asar
-    substituteInPlace tmp/.webpack/main/index.js \
+    substituteInPlace tmp/.webpack/main/index.cjs \
       --replace-fail "process.resourcesPath" "'$out/share/proton-mail'"
     asar pack tmp/ usr/lib/proton-mail/resources/app.asar
     rm -fr tmp
