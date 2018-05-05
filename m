From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 18:03:17 +0000
Message-ID: <40004.c386824165@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386824165
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one sounds good to me.

BTW, regarding `/dev/console`, most other initrd implementations don't use it either, due to e.g. this (in Debian initramfs-tools):
````
commit 619f2caded3910e5be4338c7b01d183ed4484eb6
Author: Ben Hutchings <ben@decadent.org.uk>
Date:   Wed Dec 9 18:54:59 2015 +0000

    scripts/functions: Connect panic shell to normal tty device
    
    Currently the panic shell's controlling tty is /dev/console which is
    not fully functional - the shell can't provide job control and more
    can't work out the screen size for paging.
    
    Fix this by reading /proc/consoles to find out the underlying tty
    device and then connecting the shell to it directly with the aid of
    setsid.
    
    Closes: #512679
    Signed-off-by: Ben Hutchings <ben@decadent.org.uk>

diff --git a/scripts/functions b/scripts/functions
index 531d1bd..67ce319 100644
--- a/scripts/functions
+++ b/scripts/functions
@@ -33,6 +33,8 @@ log_end_msg()
 
 panic()
 {
+       local console rest
+
        if command -v chvt >/dev/null 2>&1; then
                chvt 1
        fi
@@ -48,7 +50,20 @@ panic()
 
        run_scripts /scripts/panic
 
-       REASON="$@" PS1='(initramfs) ' /bin/sh -i </dev/console >/dev/console 2>&1
+       # Try to use setsid, which will enable job control in the shell
+       # and paging in more
+       if command -v setsid >/dev/null 2>&1; then
+               read console rest </proc/consoles
+               if [ "${console}" = "tty0" ]; then
+                       # Need to choose a specific VT
+                       console="tty1"
+               fi
+               # We don't have 'setsid -c' so we need to setsid, open
+               # the tty, and finally exec an interactive shell
+               REASON="$@" PS1='(initramfs) ' setsid sh -c "exec sh -i <>/dev/${console} 1>&0 2>&1"
+       else
+               REASON="$@" PS1='(initramfs) ' sh -i </dev/console >/dev/console 2>&1
+       fi
 }
 
 maybe_break()
````
