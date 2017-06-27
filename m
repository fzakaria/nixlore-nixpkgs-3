From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncurses: look for terminfo entries in /etc
Date: Tue, 27 Jun 2017 09:52:50 +0000
Message-ID: <26897.patch.b73a862f1777@nixpkgs.nixlore.dev>
In-Reply-To: <26897@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897/commits/b73a862f1777ad709b3088255d3967733549fbc9
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 827a556a4688..e6db7af6ee2d 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optional (mouseSupport && stdenv.isLinux) gpm;
 
   preConfigure = ''
+    # These paths end up in the default lookup chain.
+    export TERMINFO_DIRS=/etc/terminfo
+
     export PKG_CONFIG_LIBDIR="$dev/lib/pkgconfig"
     mkdir -p "$PKG_CONFIG_LIBDIR"
     configureFlagsArray+=(
