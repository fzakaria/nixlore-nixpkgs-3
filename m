From: "Andrew Cobb" <andrew.cobb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kupfer: fixing up runtime dependencies
Date: Tue, 29 Aug 2017 22:58:47 +0000
Message-ID: <28719.patch.8756c2fd81bc@nixpkgs.nixlore.dev>
In-Reply-To: <28719@nixpkgs.nixlore.dev>
References: <28719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28719/commits/8756c2fd81bc709bb26320c2f41199038964d887
X-GitHub-Login: cobbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kupfer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
index 5313713eacff..00dec397f045 100644
--- a/pkgs/applications/misc/kupfer/default.nix
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -24,7 +24,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ wrapGAppsHook intltool ];
   buildInputs = [ hicolor_icon_theme docutils libwnck3 keybinder3 ];
-  propagatedBuildInputs = [ pygobject3 gtk3 pyxdg dbus-python ];
+  propagatedBuildInputs = [ pygobject3 gtk3 pyxdg dbus-python pycairo ];
 
   configurePhase = ''
     runHook preConfigure
@@ -47,7 +47,7 @@ buildPythonApplication rec {
     python ./waf install
 
     gappsWrapperArgs+=(
-      "--prefix" "PYTHONPATH" : pythonPath
+      "--prefix" "PYTHONPATH" : "${pythonPath}"
       "--set" "PYTHONNOUSERSITE" "1"
     )
 
