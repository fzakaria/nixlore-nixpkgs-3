From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix typo and adjust commenting
Date: Tue, 21 Apr 2020 07:08:04 +0000
Message-ID: <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
In-Reply-To: <85658@nixpkgs.nixlore.dev>
References: <85658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85658/commits/8418732f292075d1371a1f10e1ba44eac5ee2083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/minigalaxy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
index f318b2f4fc35..2071a04e499f 100644
--- a/pkgs/applications/misc/minigalaxy/default.nix
+++ b/pkgs/applications/misc/minigalaxy/default.nix
@@ -1,5 +1,5 @@
 { buildPythonApplication, lib, fetchFromGitHub, glib-networking
-, gobjectIntrospection, gtk3, setuptools, gettext, wrapGAppsHook, docutils
+, gobject-introspection, gtk3, setuptools, gettext, wrapGAppsHook, docutils
 , pygobject3, requests, steam-run, webkitgtk }:
 
 buildPythonApplication rec {
@@ -13,17 +13,18 @@ buildPythonApplication rec {
     sha256 = "0m8r5gb1k9cjji64rswximl49klychxzbzxhmfrpjq57c0zg5vs8";
   };
 
+  # Don't test to avoid error
   doCheck = false;
 
-  buildInputs = [ glib-networking gobjectIntrospection gtk3 setuptools ];
+  buildInputs = [ glib-networking gobject-introspection gtk3 setuptools ];
   nativeBuildInputs = [ gettext wrapGAppsHook ];
   propagatedBuildInputs = [ docutils pygobject3 requests steam-run webkitgtk ];
 
   # Prevent homeless error
   preCheck = "export HOME=$PWD";
 
-  # Run Linux games using the Steam Runtime by using steam-run in the wrapper
   postFixup = ''
+    # Run Linux games using the Steam Runtime by using steam-run in the wrapper
     sed -e 's/exec -a "$0"/exec -a "$0" steam-run/' -i $out/bin/minigalaxy
   '';
 
