From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/73] fix: add xapps dep
Date: Tue, 26 Nov 2019 03:11:15 +0000
Message-ID: <74242.patch.f99832251d26@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/f99832251d2692125e85aa3f1e25dd3d7886f9a0
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix      | 1 +
 pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index a8f5a425a362..af516077438e 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
     libxml2
     keybinder3
   ];
+
   nativeBuildInputs = [
     autoreconfHook
     wrapGAppsHook
diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index 20211af215f5..06f1f6c9ef33 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
  buildInputs = [
   glib
   (python3.withPackages (pp: with pp; [ pygobject3 setproctitle xapp pycairo ]))
+  xapps
   gtk3
   pam
   accountsservice
