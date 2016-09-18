From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] emacs: remove a redundant NIX_CFLAGS_COMPILE
Date: Sun, 18 Sep 2016 14:34:54 +0000
Message-ID: <18730.patch.43e4b9f9f009@nixpkgs.nixlore.dev>
In-Reply-To: <18730@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730/commits/43e4b9f9f0096a31697e276502110afb0d1b5ee7
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the NIX_CFLAGS_COMPILE contains the include directory of all
of the packages in buildInputs.

This particular NIX_CFLAGS_COMPILE added the include/cairo
directory. This was properly copy-pasted from a derivation written
before glib.flattenInclude was used to copy the content of include/cairo
into include.
---
 pkgs/applications/editors/emacs/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index c5db8bdf6e18..e97a3db02f4a 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -63,9 +63,6 @@ stdenv.mkDerivation rec {
              "--with-gif=no" "--with-tiff=no" ])
     ++ lib.optional withXwidgets "--with-xwidgets";
 
-  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && withX)
-    "-I${cairo.dev}/include/cairo";
-
   preConfigure = ''
     ./autogen.sh
 
