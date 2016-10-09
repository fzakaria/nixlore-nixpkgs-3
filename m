From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Sun, 09 Oct 2016 22:59:13 +0000
Message-ID: <17015.c252519288@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-252519288
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more effort got me to this diff:
``` diff
diff --git a/pkgs/tools/misc/cloud-utils/default.nix b/pkgs/tools/misc/cloud-utils/default.nix
index 8bba00b..1200196 100644
--- a/pkgs/tools/misc/cloud-utils/default.nix
+++ b/pkgs/tools/misc/cloud-utils/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, utillinux, substituteAll, gawk, gnused }:

 stdenv.mkDerivation {
   name = "cloud-utils-0.27";
@@ -10,9 +10,11 @@ stdenv.mkDerivation {
   buildPhase = ''
     mkdir -p $out/bin
     cp bin/growpart $out/bin/growpart
-    sed -i 's|awk|gawk|' $out/bin/growpart
-    sed -i 's|sed|gnused|' $out/bin/growpart
-  '';
+    substituteInPlace $out/bin/growpart --replace "awk " "${gawk}/bin/gawk "
+    substituteInPlace $out/bin/growpart --replace "sed " "${gnused}/bin/sed "
+    substituteInPlace $out/bin/growpart --replace "sfdisk " "${utillinux}/bin/sfdisk "
+  ' ';
   dontInstall = true;
   dontPatchShebangs = true;
```
but I think a better solution here is to make a wrapper to put these utilities in the PATH.

Still getting problems like this:
``` diff
<               [ -z "${PART}" ] || fail "confused by arg ${cur}"
---
>               [ -z "${PART}" ] || fail "confu/nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2/bin/sed by arg ${cur}"
```
