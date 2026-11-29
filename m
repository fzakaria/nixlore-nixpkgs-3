From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] atlauncher: add darwin app bundle
Date: Sun, 29 Nov 2026 22:47:08 +0000
Message-ID: <595266.patch.ddc7e200a555@nixpkgs.nixlore.dev>
In-Reply-To: <595266@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266/commits/ddc7e200a555f0895963280b68fcbc70d927d77c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129224708.MtILqt9_IhPV-SM6vn6Zo87uAhNx_an7MG4MCZoKf3I@z>

Assisted-by: Claude Code (claude-opus-5-5)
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
 
