From: =?utf-8?q?Marcial_Gai=C3=9Fert?= <gaisseml@studi.informatik.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] caffeine-ng: move setuptools_scm dependency to buildInputs
Date: Sun, 01 Sep 2019 18:38:13 +0000
Message-ID: <67894.patch.d64cdba5b4b4@nixpkgs.nixlore.dev>
In-Reply-To: <67894@nixpkgs.nixlore.dev>
References: <67894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67894/commits/d64cdba5b4b4fef528ad640495c392621a197393
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools_scm is only needed during build, not whilst using the package.
---
 pkgs/tools/X11/caffeine-ng/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
index 5a9a74a7388b..b54a7303ff87 100644
--- a/pkgs/tools/X11/caffeine-ng/default.nix
+++ b/pkgs/tools/X11/caffeine-ng/default.nix
@@ -12,10 +12,13 @@ python3Packages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [ wrapGAppsHook glib ];
-  buildInputs = [ gdk-pixbuf gobject-introspection libnotify gtk3 ];
+  buildInputs = [ 
+    gdk-pixbuf gobject-introspection libnotify gtk3 
+    python3Packages.setuptools_scm
+  ];
   pythonPath = with python3Packages; [
     dbus-python docopt ewmh pygobject3 pyxdg
-    setproctitle setuptools_scm
+    setproctitle 
   ];
 
   doCheck = false; # There are no tests.
