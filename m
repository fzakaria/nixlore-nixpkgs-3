From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-pass: add rofi to deps, adjust description
Date: Fri, 29 May 2015 14:43:06 +0000
Message-ID: <8060.patch.12bfdb5ead03@nixpkgs.nixlore.dev>
In-Reply-To: <8060@nixpkgs.nixlore.dev>
References: <8060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8060/commits/12bfdb5ead03c9e889e303c3360e01f00546d416
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/pass.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/rofi/pass.nix b/pkgs/applications/misc/rofi/pass.nix
index 791cd995adba..e20c511be91e 100644
--- a/pkgs/applications/misc/rofi/pass.nix
+++ b/pkgs/applications/misc/rofi/pass.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, wmctrl, xprop, xdotool}:
+{ stdenv, fetchgit, rofi, wmctrl, xprop, xdotool}:
 
 stdenv.mkDerivation rec {
   name = "rofi-${version}";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "17k9jmmckqaw75i0qsay2gc8mrjrs6jjfwfxaggspj912sflmjng";
   };
 
-  buildInputs = [ wmctrl xprop xdotool ];
+  buildInputs = [ rofi wmctrl xprop xdotool ];
 
   dontBuild = true;
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-      description = "Rofi script to work with password-store";
+      description = "A script to make rofi work with password-store";
       homepage = https://github.com/carnager/rofi-pass;
       maintainers = [stdenv.lib.maintainers._1126];
   };
