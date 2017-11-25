From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] syncthing-gtk: clean-up
Date: Sat, 25 Nov 2017 02:24:19 +0000
Message-ID: <32016.patch.58e50b8d588c@nixpkgs.nixlore.dev>
In-Reply-To: <32016@nixpkgs.nixlore.dev>
References: <32016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32016/commits/58e50b8d588ce5330f7927b5ec50fb28b7f349ab
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing-gtk/default.nix      | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/syncthing-gtk/default.nix b/pkgs/applications/networking/syncthing-gtk/default.nix
index f47fd2d0fd64..d4e34be36dde 100644
--- a/pkgs/applications/networking/syncthing-gtk/default.nix
+++ b/pkgs/applications/networking/syncthing-gtk/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, libnotify, librsvg, psmisc, gtk3, syncthing, python2Packages }:
+{ stdenv, fetchFromGitHub, libnotify, librsvg, psmisc, gtk3, syncthing, wrapGAppsHook, gnome3, python2Packages }:
 
 python2Packages.buildPythonApplication rec {
   version = "0.9.2.3";
@@ -11,17 +11,18 @@ python2Packages.buildPythonApplication rec {
     sha256 = "0chl0f0kp6z0z00d1f3xjlicjfr9rzabw39wmjr66fwb5w5hcc42";
   };
 
-  propagatedBuildInputs = with python2Packages; [
-    syncthing dateutil pyinotify libnotify
-    (librsvg.override { withGTK = true; })
-    psmisc pygobject3 gtk3
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  buildInputs = [
+    gtk3 (librsvg.override { enableIntrospection = true; })
+    libnotify psmisc
+    # Schemas with proxy configuration
+    gnome3.gsettings_desktop_schemas
   ];
 
-  preFixup = ''
-    wrapProgram $out/bin/syncthing-gtk \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
-  '';
+  propagatedBuildInputs = with python2Packages; [
+    syncthing dateutil pyinotify pygobject3
+  ];
 
   patchPhase = ''
     substituteInPlace setup.py --replace "version = get_version()" "version = '${version}'"
