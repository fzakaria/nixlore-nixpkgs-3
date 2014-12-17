From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compile binary utility in xf86videointel
Date: Wed, 17 Dec 2014 18:12:01 +0000
Message-ID: <5352.c67365878@nixpkgs.nixlore.dev>
In-Reply-To: <5352@nixpkgs.nixlore.dev>
References: <5352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5352#issuecomment-67365878
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat if you look at the relevant configure.ac it's clear that the regular expressions in `generate-expr-from-tarballs.pl` are not capturing the needed dependencies.

One way to fix it would be to manually add all the missed dependencies (like 5 or 6) to overrides.nix. Other way would be to add an extra regex like this:
``` patch
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -207,6 +207,7 @@ while (<>) {
     process \@requires, $1 while $file =~ /XDMCP_MODULES=\"(.*)\"/g;
     process \@requires, $1 while $file =~ /XORG_MODULES=\"(.*)\"/g;
     process \@requires, $1 while $file =~ /NEEDED=\"(.*)\"/g;
+    process \@requires, $1 while $file =~ /ivo_requires=\"(.*)\"/g;
     process \@requires, $1 while $file =~ /XORG_DRIVER_CHECK_EXT\([^,]*,([^\)]*)\)/g;

     push @requires, "libxslt" if $pkg =~ /libxcb/;
```
I'm leaning towards the second approach. Do you have an opinion?
