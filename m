From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libbrotli: 1.0 -> 1.0.1.2017-10-30
Date: Mon, 27 Nov 2017 19:19:19 +0000
Message-ID: <32123.patch.486625e0fe47@nixpkgs.nixlore.dev>
In-Reply-To: <32123@nixpkgs.nixlore.dev>
References: <32123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32123/commits/486625e0fe4711fcf4d75898dc7d697b6868c352
X-GitHub-Login: kosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libbrotli/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libbrotli/default.nix b/pkgs/development/libraries/libbrotli/default.nix
index 03604e3a93e2..7eada377f0a6 100644
--- a/pkgs/development/libraries/libbrotli/default.nix
+++ b/pkgs/development/libraries/libbrotli/default.nix
@@ -1,23 +1,22 @@
-{ stdenv, fetchFromGitHub, autoconf, automake, libtool, brotliUnstable }:
+{ stdenv, fetchFromGitHub, autoreconfHook, libtool, brotli }:
 
 stdenv.mkDerivation rec {
   name = "libbrotli-${version}";
-  version = "1.0";
+  version = "1.0.1.2017-10-30";
 
   src = fetchFromGitHub {
     owner = "bagder";
     repo = "libbrotli";
-    rev = name;
-    sha256 = "0apd3hpy3vaa7brkv8v0xwz05zbd5xv86rcbkwns4x39klba3m3y";
+    rev = "a90f3a40bf597fe0bec4ddc4651bbc8470055b6f";
+    sha256 = "05zkgbnsmnn34gryk1kz6r46jgkbd2jhx2brfzhza7ddwhc3dr1j";
   };
 
-  nativeBuildInputs = [ autoconf automake libtool ];
+  nativeBuildInputs = [ autoreconfHook libtool ];
 
-  preConfigure = ''
-    cp -r ${brotliUnstable.src}/* brotli/
+  preAutoreconf = ''
+    cp -r ${brotli.src}/* brotli/
     chmod -R +700 brotli
     mkdir m4
-    autoreconf --install --force --symlink
   '';
 
   meta = with stdenv.lib; {
