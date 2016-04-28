From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: propagate dependency on pcre glib is configured to use the system libpcre. pcre is listed as a private dependency in glibs .pc file but nixos has no such distinction.
Date: Thu, 28 Apr 2016 00:06:12 +0000
Message-ID: <15046.patch.c3a8f447abe9@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046/commits/c3a8f447abe9eb705b0cded181a84bda2f3efae4
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index b3b9dfcef161..a2fdbc893790 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -58,12 +58,12 @@ stdenv.mkDerivation rec {
 
   setupHook = ./setup-hook.sh;
 
-  buildInputs = [ libelf setupHook pcre ]
+  buildInputs = [ libelf setupHook ]
     ++ optionals doCheck [ tzdata libxml2 desktop_file_utils shared_mime_info ];
 
   nativeBuildInputs = [ pkgconfig gettext perl python ];
 
-  propagatedBuildInputs = [ zlib libffi libiconv ]
+  propagatedBuildInputs = [ zlib libffi libiconv pcre ]
     ++ libintlOrEmpty;
 
   # internal pcre would only add <200kB, but it's relatively common
