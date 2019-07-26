From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ! fixup
Date: Fri, 26 Jul 2019 18:30:59 +0000
Message-ID: <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
In-Reply-To: <65429@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429/commits/48a7d3659e381ba929cc347b9de2e08f579b7399
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zsh/zsh-fast-syntax-highlighting/default.nix   | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix b/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
index 0ddbc1973675..452419bf8b09 100644
--- a/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
+++ b/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
@@ -11,16 +11,14 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "019hda2pj8lf7px4h1z07b9l6icxx4b2a072jw36lz9bh6jahp32";
   };
 
-  #adapted from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=zsh-fast-syntax-highlighting-git
-  installPhase = ''
-    _plugindir="$out/share/zsh/site-functions"
+  dontConfigure = true;
+  dontBuild = true;
 
-    cd "$src"
-    install -dm0755 "$_plugindir"
-    install -m0644 -- {,_,-}fast-* "$_plugindir"
+  installPhase = ''
+    plugindir="$out/share/zsh/site-functions"
 
-    cp -r {.,$_plugindir}/chroma
-    cp -r {.,$_plugindir}/themes
+    mkdir -p "$plugindir"
+    cp -r -- {,_,-}fast-* chroma themes "$plugindir"/
   '';
 
   meta = with lib; {
