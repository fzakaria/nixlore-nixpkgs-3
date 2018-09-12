From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] masterpdfeditor: use qtbase.qtPluginPrefix #44047
Date: Wed, 12 Sep 2018 19:37:14 +0000
Message-ID: <46579.patch.63b897a473bb@nixpkgs.nixlore.dev>
In-Reply-To: <46579@nixpkgs.nixlore.dev>
References: <46579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46579/commits/63b897a473bba49e0882362224def68c8bc08803
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/masterpdfeditor/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
index c5a125e95adf..c821690e14fe 100644
--- a/pkgs/applications/misc/masterpdfeditor/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor/default.nix
@@ -17,8 +17,9 @@ in stdenv.mkDerivation {
 
   dontStrip = true;
 
+  # Please remove this when #44047 is fixed
   postInstall = ''
-    wrapProgram $out/bin/masterpdfeditor5 --prefix QT_PLUGIN_PATH : ${qtbase}/lib/qt-5.${lib.versions.minor qtbase.version}/plugins
+    wrapProgram $out/bin/masterpdfeditor5 --prefix QT_PLUGIN_PATH : ${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
   '';
 
   installPhase = ''
