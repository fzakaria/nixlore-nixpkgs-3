From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mockoon: 9.6.1 -> 9.11.0 (#540323)
Date: Tue, 29 Dec 2026 21:02:21 +0000
Message-ID: <609112.patch.5763515c4eb8@nixpkgs.nixlore.dev>
In-Reply-To: <609112@nixpkgs.nixlore.dev>
References: <609112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609112/commits/5763515c4eb84581ff685642f2a34650698ff563
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 89dbc4d578bf557ce7091193392aa4551944d25c)
---
 pkgs/by-name/mo/mockoon/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index fa905d8762b9..652a6414b1d3 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -6,18 +6,18 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mockoon";
-  version = "9.6.1";
+  version = "9.11.0";
   src = fetchurl {
     url = "https://github.com/mockoon/mockoon/releases/download/v${finalAttrs.version}/mockoon-${finalAttrs.version}.x86_64.AppImage";
-    hash = "sha256-Y6DmoWGvNp0cvRYgDDMHul5K6CzhiWxMxVTR+W9PE5E=";
+    hash = "sha256-rKWJwWYdnnqu4KoWoqFYjsvhNaB92UGMsjNBGeaarls=";
   };
 
   extraInstallCommands = ''
-    install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    install -Dm 444 ${finalAttrs.contents}/com.mockoon.app.desktop -t $out/share/applications
     cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
-    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    substituteInPlace $out/share/applications/com.mockoon.app.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
