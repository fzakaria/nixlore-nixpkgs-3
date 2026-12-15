From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] atlauncher: add darwin app bundle
Date: Tue, 15 Dec 2026 15:37:27 +0000
Message-ID: <602818.patch.30cacbb38bac@nixpkgs.nixlore.dev>
In-Reply-To: <602818@nixpkgs.nixlore.dev>
References: <602818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602818/commits/30cacbb38bac6a0844afaf2bb97bf0c8e9289bbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit ddc7e200a555f0895963280b68fcbc70d927d77c)
---
 pkgs/by-name/at/atlauncher/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index f36f270c1108..1ab655bf9373 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -1,4 +1,5 @@
 {
+  desktopToDarwinBundle,
   fetchFromGitHub,
   gradle_8,
   jdk17_headless,
@@ -48,7 +49,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     gradle
     makeWrapper
-  ];
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
@@ -110,7 +112,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ''
       install -D -m444 ${packagingDir}/atlauncher.desktop -t $out/share/applications
       install -D -m444 ${packagingDir}/atlauncher.metainfo.xml -t $out/share/metainfo
+    ''
+    # With a png, desktopToDarwinBundle skips the svg and makes only a 128x128 app icon
+    + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       install -D -m444 ${packagingDir}/atlauncher.png -t $out/share/icons/hicolor/128x128/apps
+    ''
+    + ''
       install -D -m444 ${packagingDir}/atlauncher.svg -t $out/share/icons/hicolor/scalable/apps
     '';
 
