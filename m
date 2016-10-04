From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Tue, 04 Oct 2016 14:55:44 +0000
Message-ID: <19222.c251412749@nixpkgs.nixlore.dev>
In-Reply-To: <19222@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#issuecomment-251412749
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some stylistic nitpicks:
``` patch
diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
index 0095f85..238823b 100644
--- a/pkgs/development/tools/misc/lsof/default.nix
+++ b/pkgs/development/tools/misc/lsof/default.nix
@@ -1,11 +1,10 @@
-{ stdenv, fetchurl }:
-let pkgs = import <nixpkgs> {};
-in
+{ stdenv, fetchurl, ncurses }:
+
 stdenv.mkDerivation rec {
   name = "lsof-${version}";
   version = "4.89";

-  buildInputs = [ pkgs.ncurses ];
+  buildInputs = [ ncurses ];

   src = fetchurl {
     urls =
@@ -25,10 +24,12 @@ stdenv.mkDerivation rec {
   };

   unpackPhase = "tar xvjf $src; cd lsof_*; tar xvf lsof_*.tar; sourceRoot=$( echo lsof_*/); ";
-  
+
   patches = [ ./dfile.patch ];

-  preBuild = "sed -i Makefile -e 's/^CFGF=/&   -DHASIPv6=1/;' -e s/-lcurses/-lncurses/ ;";
+  preBuild = ''
+    sed -i Makefile -e 's/^CFGF=/& -DHASIPv6=1/;' -e 's/-lcurses/-lncurses/'
+  '';

   configurePhase = ''
     # Stop build scripts from searching global include paths
```
