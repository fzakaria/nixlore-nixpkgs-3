From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] gnuradio: force wxgui and pygtk check to true
Date: Wed, 12 Jul 2017 22:07:15 +0000
Message-ID: <27344.patch.6e9140d5c344@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344/commits/6e9140d5c344078f0cfc1c10a9de4aab705bd7ed
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enables gnuradio-companion compilation in headless/nix-multiuser environment
---
 pkgs/applications/misc/gnuradio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
index 41466fa6fc02..058c8a8d9451 100644
--- a/pkgs/applications/misc/gnuradio/default.nix
+++ b/pkgs/applications/misc/gnuradio/default.nix
@@ -65,8 +65,11 @@ stdenv.mkDerivation rec {
 
   setupHook = [ grcSetupHook ];
 
+  # patch wxgui and pygtk check due to python importerror in a headless environment
   preConfigure = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-unused-variable -std=c++11"
+    sed -i 's/.*wx\.version.*/set(WX_FOUND TRUE)/g' gr-wxgui/CMakeLists.txt
+    sed -i 's/.*pygtk_version.*/set(PYGTK_FOUND TRUE)/g' grc/CMakeLists.txt
   '';
 
   # Framework path needed for qwt6_qt4 but not qwt5
