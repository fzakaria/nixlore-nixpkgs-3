From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl service pack
Date: Wed, 10 Aug 2016 12:13:01 +0000
Message-ID: <16217.c238848269@nixpkgs.nixlore.dev>
In-Reply-To: <16217@nixpkgs.nixlore.dev>
References: <16217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16217#issuecomment-238848269
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay.   Well as a local kludge I added the linux headers to musl like glibc/uclibc do:
``` patch
commit 426994ad67ae1faf8cb710c1fb667b2676343658
Author: Will Dietz <w@wdtz.org>
Date:   Tue Jul 12 08:14:39 2016 -0500

    Add linux headers to musl so we can build things like libunwind.

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index ba62652..665a504 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cross ? null, gccCross ? null }:
+{ stdenv, fetchurl, cross ? null, gccCross ? null, linuxHeaders }:

 stdenv.mkDerivation rec {
   name    = "musl-${version}${stdenv.lib.optionalString (cross != null) ''-${cross.arch}''}";
@@ -30,6 +30,12 @@ stdenv.mkDerivation rec {
   dontStrip = true;
   dontCrossStrip = true;

+  postInstall = ''
+    # Make linux headers available to users of this libc.
+    # Not sure why, but link in all but scsi directory as that's what uclibc/glibc do.
+    (cd $dev/include && ln -s $(ls -d ${linuxHeaders}/include/* | grep -v "scsi$") .)
+  '';
+
   passthru = {
     # isMusl can be dropped when/if providing the dynamicLinker
     # name through the libc is adopted
```
Unfortunately my tree is a bit of a mess so rebase'ing bits or generally separating from my own changes will take some time :innocent: .
