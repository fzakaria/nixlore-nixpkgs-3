From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Fri, 15 Feb 2019 23:36:30 +0000
Message-ID: <55531.rc257425117@nixpkgs.nixlore.dev>
In-Reply-To: <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev> <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#discussion_r257425117
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +        --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
> +      wrapProgram $dir/lpd/filter_${model} \
> +        --prefix PATH : ${stdenv.lib.makeBinPath [
> +          coreutils ghostscript gnugrep gnused which
> +        ]}
> +    # need to use i686 glibc here, these are 32bit proprietary binaries
> +    interpreter=${pkgsi686Linux.glibc}/lib/ld-linux.so.2
> +    patchelf --set-interpreter "$interpreter" $dir/lpd/brmfcl3770cdwfilter

I think using the `$(cat $NIX_CC/nix-support/dynamic-linker)`  way to figure out the right `ld-linux.so` is probably better. Since this is called using `pkgsi686Linux.callPackage` it'll end up relying on the right ld-linux interpreter (I think). A tad annoying that (in that particular driver) they only ship 32 bit binaries.

```diff
diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
index 9fa1c052597..658fe3af77c 100644
--- a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
@@ -40,9 +40,8 @@ in rec {
         --prefix PATH : ${stdenv.lib.makeBinPath [
           coreutils ghostscript gnugrep gnused which
         ]}
-    # need to use i686 glibc here, these are 32bit proprietary binaries
-    interpreter=${pkgsi686Linux.glibc}/lib/ld-linux.so.2
-    patchelf --set-interpreter "$interpreter" $dir/lpd/brmfcl3770cdwfilter
+      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+        $dir/lpd/brmfcl3770cdwfilter
     '';
 
     meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f43c955befc..780fe3ff2ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22895,6 +22895,7 @@ in
   mfcl2740dwcupswrapper = callPackage ../misc/cups/drivers/mfcl2740dwcupswrapper { };
   mfcl2740dwlpr = callPackage ../misc/cups/drivers/mfcl2740dwlpr { };
 
+  # This driver is only available as a 32 bit proprietary binary driver
   mfcl3770cdwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/mfcl3770cdw/default.nix { }).driver;
   mfcl3770cdwcupswrapper = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/mfcl3770cdw/default.nix { }).cupswrapper;
 
```

* * *

I'm wondering what is the difference for the end-user between this way (pkgsi686Linux.callPackage) and the way the other drivers do it (callPackage + using pkgsi686Linux.glibc). Seems like only printer drivers do the whole `interpreter=${pkgsi686Linux.glibc}/lib/ld-linux.so.2` thing.
