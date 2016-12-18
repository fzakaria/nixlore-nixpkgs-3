From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] make-initrd: ensure that files are added in sorted order
Date: Sun, 18 Dec 2016 22:35:43 +0000
Message-ID: <21273.patch.05b2926b5fe4@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273/commits/05b2926b5fe4065bc680094313ee6b1058db4f09
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

joachifm: the original commits were
https://github.com/NixOS/nixpkgs/pull/2281/commits/41568013d6468dff59f636f260701d79bb8882ca
https://github.com/NixOS/nixpkgs/pull/2281/commits/3d28eb3d5ee3560a7dbd2e0b7ab0545dc101dbd6
I squashed them together and updated the commit message.

Note that it appears that it is not strictly necessary to sort the files
for `nix-build --check` to succeed, but it can't hurt either.
---
 pkgs/build-support/kernel/make-initrd.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 89021caa5834..8ef908d965a7 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -39,7 +39,7 @@ mkdir -p $out
 for PREP in $prepend; do
   cat $PREP >> $out/initrd
 done
-(cd root && find * -print0 | cpio -o -H newc -R 0:0 --null | perl $cpioClean | $compressor >> $out/initrd)
+(cd root && find * -print0 | sort -z | cpio -o -H newc -R 0:0 --null | perl $cpioClean | $compressor >> $out/initrd)
 
 if [ -n "$makeUInitrd" ]; then
     mv $out/initrd $out/initrd.gz
