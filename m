From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad: install IPC addons into stock plugins path
Date: Tue, 15 Dec 2026 10:08:08 +0000
Message-ID: <602712.patch.bbd13b1d0cce@nixpkgs.nixlore.dev>
In-Reply-To: <602712@nixpkgs.nixlore.dev>
References: <602712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602712/commits/bbd13b1d0cce0b9f0c1cf22ef90c7e09d018cb77
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 1aa4697a39b0..c7223b676d4f 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -166,9 +166,15 @@ let
           unzip $pkg/addon.zip -d unpacked
 
           folder_name=$(jq .identifier unpacked/metadata.json --raw-output | tr . _)
+          runtime=$(jq '.versions[0].runtime // "swig"' unpacked/metadata.json --raw-output)
           for d in unpacked/*; do
             if [ -d "$d" ]; then
-              dest=$out/share/kicad/scripting/$(basename $d)/$folder_name
+              # KiCad finds IPC plugins in <stock data>/plugins, not in scripting/plugins
+              if [ "$runtime" = ipc ] && [ "$(basename $d)" = plugins ]; then
+                dest=$out/share/kicad/plugins/$folder_name
+              else
+                dest=$out/share/kicad/scripting/$(basename $d)/$folder_name
+              fi
               mkdir -p $(dirname $dest)
 
               mv $d $dest
