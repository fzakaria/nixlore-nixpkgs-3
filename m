From: "Benjamin Mellor" <ben@smokingkangaroo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] syncthing-gtk: explicitly depend on gobjectIntrospection
Date: Sat, 25 Nov 2017 02:24:23 +0000
Message-ID: <32016.patch.a1555c022c26@nixpkgs.nixlore.dev>
In-Reply-To: <32016@nixpkgs.nixlore.dev>
References: <32016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32016/commits/a1555c022c26eb157133de634dba6a80a1cfef60
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing-gtk/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing-gtk/default.nix b/pkgs/applications/networking/syncthing-gtk/default.nix
index a8fced65209b..9760ed22025c 100644
--- a/pkgs/applications/networking/syncthing-gtk/default.nix
+++ b/pkgs/applications/networking/syncthing-gtk/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, libnotify, librsvg, psmisc, gtk3, substituteAll, syncthing, wrapGAppsHook, gnome3, python2Packages }:
+{ stdenv, fetchFromGitHub, libnotify, librsvg, psmisc, gtk3, substituteAll, syncthing, wrapGAppsHook, gnome3, python2Packages, gobjectIntrospection }:
 
 python2Packages.buildPythonApplication rec {
   version = "0.9.2.7";
@@ -11,7 +11,11 @@ python2Packages.buildPythonApplication rec {
     sha256 = "08k7vkibia85klwjxbnzk67h4pphrizka5v9zxwvvv3cisjiclc2";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook ];
+  nativeBuildInputs = [
+    wrapGAppsHook
+    # For setup hook populating GI_TYPELIB_PATH
+    gobjectIntrospection
+  ];
 
   buildInputs = [
     gtk3 (librsvg.override { enableIntrospection = true; })
