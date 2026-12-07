From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildtorrent: 0.8 -> 0.9.1
Date: Mon, 07 Dec 2026 21:50:01 +0000
Message-ID: <598949.patch.524ba367e507@nixpkgs.nixlore.dev>
In-Reply-To: <598949@nixpkgs.nixlore.dev>
References: <598949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598949/commits/524ba367e507899a45a616a097a5bf7ef85764b6
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/bu/buildtorrent/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/buildtorrent/package.nix b/pkgs/by-name/bu/buildtorrent/package.nix
index abf7388fb90c..ba792a66ccab 100644
--- a/pkgs/by-name/bu/buildtorrent/package.nix
+++ b/pkgs/by-name/bu/buildtorrent/package.nix
@@ -2,21 +2,30 @@
   lib,
   stdenv,
   fetchurl,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildtorrent";
-  version = "0.8";
+  version = "0.9.1";
 
   src = fetchurl {
-    url = "https://mathr.co.uk/blog/code/buildtorrent-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-6OJ2R72ziHOsVw1GwalompKwG7Z/WQidHN0IeE9wUtA=";
+    url = "https://mathr.co.uk/web/buildtorrent/buildtorrent-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ynsjFdv9sJj2CK9VbrgN6I+YmurhjknxBa21sPa3KTc=";
   };
 
+  # versionsort is GNU-only; without _GNU_SOURCE upstream falls back to alpha sort
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace buildtorrent.c --replace-fail "#define _GNU_SOURCE" ""
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Simple commandline torrent creator";
-    homepage = "https://mathr.co.uk/blog/torrent.html";
-    license = lib.licenses.gpl3Plus;
+    homepage = "https://mathr.co.uk/web/buildtorrent.html";
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.all;
     mainProgram = "buildtorrent";
