From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] glib: Fix cross compiling
Date: Sat, 18 Jan 2020 23:10:27 +0000
Message-ID: <77999.patch.89c9ec441a1e@nixpkgs.nixlore.dev>
In-Reply-To: <77999@nixpkgs.nixlore.dev>
References: <77999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77999/commits/89c9ec441a1ea5add3e4b25358dbe42b3bd100eb
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 8a07a9f9f227..6ce82aa8283c 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -71,7 +71,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig perl python gettext ];
 
-  propagatedBuildInputs = [ zlib libffi gettext libiconv ];
+  propagatedNativeBuildInputs = [ gettext ];
+
+  propagatedBuildInputs = [ zlib libffi libiconv ];
 
   # internal pcre would only add <200kB, but it's relatively common
   configureFlags = [ "--with-pcre=system" ]
