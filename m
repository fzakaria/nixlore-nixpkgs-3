From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kicad: fix addons missing from stock data path
Date: Tue, 15 Dec 2026 10:08:07 +0000
Message-ID: <602712.patch.86e33e866c9e@nixpkgs.nixlore.dev>
In-Reply-To: <602712@nixpkgs.nixlore.dev>
References: <602712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602712/commits/86e33e866c9ea64e6cca8d0404f3acc9469ef076
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 4fc224df47ae..1aa4697a39b0 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -249,6 +249,8 @@ stdenv.mkDerivation rec {
     ln -s ${template_dir} $out/template
   '';
 
+  # baseWithTemplate links whole directories, which symlinkJoin cannot merge
+  # addons into, so join from base and replace template/ the same way.
   stockDataPath =
     if addons == [ ] then
       baseWithTemplate
@@ -256,9 +258,13 @@ stdenv.mkDerivation rec {
       symlinkJoin {
         name = "kicad_stock_data_path";
         paths = [
-          baseWithTemplate
+          "${base}/share/kicad"
           "${addonsJoined}/share/kicad"
         ];
+        postBuild = ''
+          rm -r $out/template
+          ln -s ${template_dir} $out/template
+        '';
       };
 
   # We are emulating wrapGAppsHook3, along with other variables to the wrapper
