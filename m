From: =?utf-8?q?Ferry_J=C3=A9r=C3=A9mie?= <ferryjeremie@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guake needs locale, not gettext for i18n
Date: Sat, 25 Jan 2020 15:08:03 +0000
Message-ID: <78471.patch.6cdfdf8a651a@nixpkgs.nixlore.dev>
In-Reply-To: <78471@nixpkgs.nixlore.dev>
References: <78471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78471/commits/6cdfdf8a651a6c7593d215475b062106cdd835d6
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/guake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/guake/default.nix b/pkgs/applications/misc/guake/default.nix
index d403ddc8b26c..df0dcb51b819 100644
--- a/pkgs/applications/misc/guake/default.nix
+++ b/pkgs/applications/misc/guake/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , python3
-, gettext
+, locale
 , gobject-introspection
 , wrapGAppsHook
 , gtk3
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
   strictDeps = false;
 
   nativeBuildInputs = [
-    gettext
+    locale
     gobject-introspection
     wrapGAppsHook
     python3.pkgs.pip
