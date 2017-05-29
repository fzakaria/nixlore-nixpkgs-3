From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixup calibre RPATH stuff
Date: Mon, 29 May 2017 14:25:42 +0000
Message-ID: <26209.patch.79a7a8fb9d6d@nixpkgs.nixlore.dev>
In-Reply-To: <26209@nixpkgs.nixlore.dev>
References: <26209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26209/commits/79a7a8fb9d6dfab07f6966c304e161849192ccba
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 6dcd96216cb3..ff818d795606 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -61,6 +61,13 @@ stdenv.mkDerivation rec {
     chardet cherrypy html5lib_0_9999999 odfpy routes
   ]);
 
+  # Before we do various fixups, remove qt tree---this means the
+  # standard RPATH shrinking code will remove the references.  Should
+  # be obsoleted when NixOS/patchelf#98 is released.
+  preFixup = ''
+    rm -rf $(pwd)/../__nix_qt5__
+  '';
+
   installPhase = ''
     export HOME=$TMPDIR/fakehome
     export POPPLER_INC_DIR=${poppler_utils.dev}/include/poppler
