From: =?utf-8?q?Ferry_J=C3=A9r=C3=A9mie?= <ferryjeremie@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] correction on Guake i18n : guake use C locales (not gettext directly)
Date: Sun, 26 Jan 2020 00:14:19 +0000
Message-ID: <78488.patch.fa4fc34dcde0@nixpkgs.nixlore.dev>
In-Reply-To: <78488@nixpkgs.nixlore.dev>
References: <78488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78488/commits/fa4fc34dcde087043a0175fb023c4d5dbb65cf62
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/guake/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/guake/default.nix b/pkgs/applications/terminal-emulators/guake/default.nix
index d403ddc8b26c..481c7255441f 100644
--- a/pkgs/applications/terminal-emulators/guake/default.nix
+++ b/pkgs/applications/terminal-emulators/guake/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , python3
-, gettext
+, glibcLocales
 , gobject-introspection
 , wrapGAppsHook
 , gtk3
@@ -31,13 +31,13 @@ python3.pkgs.buildPythonApplication rec {
   strictDeps = false;
 
   nativeBuildInputs = [
-    gettext
     gobject-introspection
     wrapGAppsHook
     python3.pkgs.pip
   ];
 
   buildInputs = [
+    glibcLocales
     gtk3
     keybinder3
     libnotify
@@ -46,6 +46,8 @@ python3.pkgs.buildPythonApplication rec {
     vte
   ];
 
+  makeWrapperArgs = [ "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive" ];
+
   propagatedBuildInputs = with python3.pkgs; [
     dbus-python
     pbr
