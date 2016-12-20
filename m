From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Tue, 20 Dec 2016 00:14:15 +0000
Message-ID: <21273.c268116605@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-268116605
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the remaining part besides `cpio --reproducible` is the mtimes. This works for me at least (and gets rid of `cpio-clean.pl`):

````
diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 89021ca..a9be7e5 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -39,7 +39,9 @@ mkdir -p $out
 for PREP in $prepend; do
   cat $PREP >> $out/initrd
 done
-(cd root && find * -print0 | cpio -o -H newc -R 0:0 --null | perl $cpioClean | $compressor >> $out/initrd)
+
+find root -print0 | xargs -0r touch --no-dereference --date="@1"
+(cd root && find * -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | $compressor >> $out/initrd)
 
 if [ -n "$makeUInitrd" ]; then
     mv $out/initrd $out/initrd.gz
````

Stolen from https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=845034.
