From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] Weston: prevent install to chown root weston-launch.
Date: Sat, 23 Mar 2013 20:02:28 +0000
Message-ID: <404.patch.c2189c49c673@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404/commits/c2189c49c6735e1f1611e9897686e76ee0dc4fce
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This operation fails with permission denied, and since this launcher is only
needed when not running under X, I leave it disabled for the moment.
---
 pkgs/applications/window-managers/weston/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index ffd7c241ee4c..c8919c1064ba 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
 
   preConfigure = "autoreconf -vfi";
 
+  # prevent install target to chown root weston-launch, which fails
+  configureFlags = ''
+    --disable-setuid-install
+  '';
+
   meta = {
     description = "Reference implementation of a Wayland compositor";
     homepage = http://wayland.freedesktop.org/;
