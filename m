From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xnee: drop gtk2
Date: Thu, 17 Dec 2026 14:37:44 +0000
Message-ID: <603796.patch.fdd1b58abddd@nixpkgs.nixlore.dev>
In-Reply-To: <603796@nixpkgs.nixlore.dev>
References: <603796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603796/commits/fdd1b58abddd5e705a0a53453b5635629d8019ea
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xn/xnee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index 09ced2d262a8..5a2c371e5f8f 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -6,7 +6,6 @@
   fetchDebianPatch,
   autoreconfHook,
   pkg-config,
-  gtk2,
   libx11,
   libxext,
   libxi,
@@ -61,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk2
     libx11
     libxext
     libxi
@@ -72,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--disable-gnome-applet"
+    # gnee, the GUI, needs the deprecated gtk2
+    "--disable-gui"
     # Do a static build because `libxnee' doesn't get installed anyway.
     "--enable-static"
   ];
