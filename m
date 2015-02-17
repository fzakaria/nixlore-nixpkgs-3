From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdrtools: Update to 3.00
Date: Tue, 17 Feb 2015 07:29:49 +0000
Message-ID: <6387.patch.2366453d2fc9@nixpkgs.nixlore.dev>
In-Reply-To: <6387@nixpkgs.nixlore.dev>
References: <6387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6387/commits/2366453d2fc9e76d1f3bdd51c4b9ee6be49e3106
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cdrtools/default.nix | 22 +++++----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/cdrtools/default.nix b/pkgs/applications/misc/cdrtools/default.nix
index d96236c94ee0..fe7f3a4ea240 100644
--- a/pkgs/applications/misc/cdrtools/default.nix
+++ b/pkgs/applications/misc/cdrtools/default.nix
@@ -1,31 +1,19 @@
-{stdenv, fetchurl}:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "cdrtools-2.01";
+  name = "cdrtools-3.00";
 
-  configurePhase = "prefix=$out";
-
-  #hack, I'm getting "chown: invalid user: `bin" error, so replace chown by a nop dummy script
-  preInstall = ''
-    mkdir "$TMP/bin"
-    for i in chown chgrp; do
-      echo '#!/bin/sh' >> "$TMP/bin/$i"
-      chmod +x "$TMP/bin/$i"
-      PATH="$TMP/bin:$PATH"
-    done
-  '';
+  configurePhase = "true";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdrtools/${name}.tar.bz2";
-    sha256 = "08kc5w4z5k2ka7i05an7gfzzp0fsrc403riav7bw8xws0rsn32vj";
+    sha256 = "0ga2fdwn3898jas5mabb6cc2al9acqb2yyzph2w76m85414bd73z";
   };
 
-  patches = [./cdrtools-2.01-install.patch];
+  patches = [ ./cdrtools-2.01-install.patch ];
 
   meta = {
     homepage = http://sourceforge.net/projects/cdrtools/;
     description = "Highly portable CD/DVD/BluRay command line recording software";
-    broken = true;              # Build errors, probably because the source
-                                # can't deal with recent versions of gcc.
   };
 }
