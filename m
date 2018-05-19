From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghostscript: apply patch for CVE-2018-10194
Date: Sat, 19 May 2018 09:10:52 +0000
Message-ID: <40763.patch.c9a9bd4f637d@nixpkgs.nixlore.dev>
In-Reply-To: <40763@nixpkgs.nixlore.dev>
References: <40763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40763/commits/c9a9bd4f637d5c7eb15aa683dde99ab5fdc74ede
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9dbc5f888c67990543335c045347f2c94c0b42b6)
---
 pkgs/misc/ghostscript/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 71bc123a670b..46a2b9ee555f 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./urw-font-files.patch
+    (fetchpatch {
+      name = "CVE-2018-10194.patch";
+      url = "http://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=39b1e54b2968620723bf32e96764c88797714879;hp=fb4c58a0e097e39547dde3d46893ce1b05d19539";
+      sha256 = "0zdd22gj0b8zf1rfzd3f6hxqwkfn3q3qgb2fhzclfw009mlszknx";
+    })
   ];
 
   preConfigure = ''
