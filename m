From: "Michael Ekstrand" <md@ekstrandom.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano: 2.5.3 -> 2.6.1
Date: Tue, 28 Jun 2016 01:40:56 +0000
Message-ID: <16565.patch.fe56226b86dc@nixpkgs.nixlore.dev>
In-Reply-To: <16565@nixpkgs.nixlore.dev>
References: <16565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16565/commits/fe56226b86dcde3f8c173e87c5ed7c934f9a3043
X-GitHub-Login: mdekstrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrades Nano to the (non-GNU) version 2.6.1.
---
 pkgs/applications/editors/nano/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index efec2410f9b5..5e270d03a82f 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -12,10 +12,10 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "nano-${version}";
-  version = "2.5.3";
+  version = "2.6.1";
   src = fetchurl {
-    url = "mirror://gnu/nano/${name}.tar.gz";
-    sha256 = "1vhjrcydcfxqq1719vcsvqqnbjbq2523m00dhzag5vwzkc961c5j";
+    url = "https://nano-editor.org/dist/v2.6/${name}.tar.gz";
+    sha256 = "56f2ba1c532647bee36abd5f87a714400af0be084cf857a65bc8f41a0dc28fe5";
   };
   nativeBuildInputs = [ texinfo ] ++ optional enableNls gettext;
   buildInputs = [ ncurses ];
