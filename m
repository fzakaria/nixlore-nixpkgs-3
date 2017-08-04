From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Fri, 04 Aug 2017 16:58:34 +0000
Message-ID: <27935.c320300105@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320300105
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modified kmod patch, please check/verify before merging.
<pre>
 cat batonsec-kmod.patch
diff -ru a/kernel/kmod.c b/kernel/kmod.c
--- a/kernel/kmod.c	2016-04-21 17:06:09.882281660 +0200
+++ b/kernel/kmod.c	2016-04-21 17:08:17.458949309 +0200
@@ -290,11 +290,12 @@
 	   out the path to be used prior to this point and are now operating
 	   on that copy
 	*/
-	if ((strncmp(sub_info->path, "/sbin/", 6) && strncmp(sub_info->path, "/usr/lib/", 9) &&
-	     strncmp(sub_info->path, "/lib/", 5) && strncmp(sub_info->path, "/lib64/", 7) &&
-	     strncmp(sub_info->path, "/usr/libexec/", 13) && strncmp(sub_info->path, "/usr/bin/", 9) &&
-	     strncmp(sub_info->path, "/usr/sbin/", 10) && strcmp(sub_info->path, "/bin/false") &&
-	     strcmp(sub_info->path, "/usr/share/apport/apport")) || strstr(sub_info->path, "..")) {
+	if ((strncmp(sub_info->path, "/run/current-system/sw/bin/", 27) &&
+	     strncmp(sub_info->path, "/run/current-system/sw/sbin/", 28) &&
+	     strncmp(sub_info->path, "/bin/false", 10) &&
+	     strncmp(sub_info->path, "/nix/store/", 11) &&
+	     strncmp(sub_info->path, "/run/current-system/systemd/", 28)) ||
+	    strstr(sub_info->path, "..")) {
 		printk(KERN_ALERT "grsec: denied exec of usermode helper binary %.950s located outside of permitted system paths\n", sub_info->path);
 		retval = -EPERM;
 		goto out;
</pre>
