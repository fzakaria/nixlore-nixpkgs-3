From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pelican-panel: display version in the app
Date: Fri, 11 Dec 2026 10:11:43 +0000
Message-ID: <600723.patch.423738d97de7@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723/commits/423738d97de798470c66a6fb00098cf98e5a8210
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also removes unnecessary name definition
---
 pkgs/by-name/pe/pelican-panel/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index b4711aea9f64..21329aa9d4c3 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -10,8 +10,6 @@
   enablePlugins ? false,
 }:
 php85.buildComposerProject2 (finalAttrs: {
-  name = "${finalAttrs.pname}-${finalAttrs.version}";
-
   pname = "pelican-panel";
   version = "1.0.0";
 
@@ -53,6 +51,10 @@ php85.buildComposerProject2 (finalAttrs: {
     ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
     ln -s ${dataDir}/storage $out/storage
 
+    # Updates the version reported in the app
+    substituteInPlace $out/config/app.php \
+      --replace-fail "'version' => 'canary'" "'version' => '${finalAttrs.version}'"
+
     runHook postInstall
   '';
 
