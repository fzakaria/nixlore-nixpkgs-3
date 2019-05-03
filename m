From: "typedfern" <typedfern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pfstools cannot import pictures in RAW format
Date: Fri, 03 May 2019 05:54:46 +0000
Message-ID: <60841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60841
X-GitHub-Login: typedfern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package "pfstools" installs a bash script, called "pfsindcraw", for importing camera pictures in raw format.

However, the nix-distributed version fails, because one of the programs it relies on, "pfsinppm", is not compiled (because it requires netpbm being installed).

### Steps to reproduce

1) Install pfstools
2) Try to import a raw camera picture: pfsindcraw camera.raw >camera.pfs

Expected result: The output file "camera.pfs" having several megabytes of PFS data.

Actual result: "pfsinppm program not found. Check if pfstools are compiled with netpbm support."

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1806.928ff62213b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(typedfern): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Workaround

I managed to get it to work normally by using tiff instead of pbm as the intermediate format between RAW and PFS; here is the patch:

```diff
diff -pruN a/src/fileformat/pfsindcraw.in b/src/fileformat/pfsindcraw.in
--- a/src/fileformat/pfsindcraw.in      2017-11-13 18:38:27.000000000 +0100
+++ b/src/fileformat/pfsindcraw.in      2018-12-30 17:23:03.837192536 +0100
@@ -28,8 +28,8 @@ if ! which dcraw 2>/dev/null 1>/dev/null
     exit 1;
 fi
 
-if ! which pfsinppm 2>/dev/null 1>/dev/null; then
-    echo >&2 "pfsindcraw: pfsinppm program not found. Check if pfstools are compiled with netpbm support."
+if ! which pfsintiff 2>/dev/null 1>/dev/null; then
+    echo >&2 "pfsindcraw: pfsintiff program not found. Check if pfstools are compiled with TIFF support."
     exit 1;
 fi
 
@@ -56,9 +56,9 @@ fi
 while test "$1"; do
 
       file_pattern="$1"
-
-      dcraw -c -o $COLORSPACE -4 -w "$file_pattern" | pfsinppm - 2> /dev/null | \
-          pfstag --set "FILE_NAME=${file_pattern}" --set "LUMINANCE=RELATIVE"
-      
+      temporary=`mktemp`
+      dcraw -c -o $COLORSPACE -4 -w -T "$file_pattern" >$temporary
+      pfsintiff $temporary 2> /dev/null | pfstag --set "FILE_NAME=${file_pattern}" --set "LUMINANCE=RELATIVE"
+      rm $temporary
       shift
 done
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60841
