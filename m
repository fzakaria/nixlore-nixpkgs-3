From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add complete meta attribute
Date: Sun, 25 Nov 2012 12:58:24 +0000
Message-ID: <196.patch.3d49da0c0a99@nixpkgs.nixlore.dev>
In-Reply-To: <196@nixpkgs.nixlore.dev>
References: <196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196/commits/3d49da0c0a99ab6d6df283d66b3dac417521b5cf
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/despotify/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/despotify/default.nix b/pkgs/development/libraries/despotify/default.nix
index 481403d4cc62..13732d34e093 100644
--- a/pkgs/development/libraries/despotify/default.nix
+++ b/pkgs/development/libraries/despotify/default.nix
@@ -21,7 +21,14 @@ stdenv.mkDerivation rec {
   installPhase = "make LDCONFIG=true INSTALL_PREFIX=$out install";
 
   meta = {
-    homepage = "despotify.se";
+    description = "Open source Spotify client and library";
+    longDescription = ''
+      despotify is a open source implementation of the Spotify API.  This
+      package provides both a library and a few already quite useful,
+      proof-of-concept clients.
+    '';
+    homepage = "http://despotify.se";
+    license = stdenv.lib.licenses.bsd2;
   };
 
 }
