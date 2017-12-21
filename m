From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 00:11:54 +0000
Message-ID: <32899.rc158168923@nixpkgs.nixlore.dev>
In-Reply-To: <32899.rc158158993@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev> <32899.rc158158993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158168923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv.c
> @@ -20,56 +21,112 @@
> [...]
> +
> +  filtered_envp[n] = NULL;
> +  return filtered_envp;
> +}
> +
> +void bind(char *from, char *to) {
> +  if (mkdir(to, 0755) < 0)
> +    errorf(EX_IOERR, "mkdir");

Which one do you find more informative?
```diff
--- main.c      2017-12-21 01:04:18.626520276 +0100
+++ main2.c     2017-12-21 01:06:39.371742074 +0100
@@ -1,15 +1,15 @@
 #define _GNU_SOURCE
 #include <errno.h>
 #include <error.h>
 #include <sysexits.h>
 #include <sys/stat.h>
 #define errorf(status, fmt, ...)                                               \
   error_at_line(status, errno, __FILE__, __LINE__, fmt, ##__VA_ARGS__)
 int main(int argc, char *argv[])
 {
   mkdir("/foo/bar", 0755);
-  errorf(EX_OSERR, "mkdir");
+  errorf(EX_OSERR, "failed to create directory '%s'", "/foo/bar");
   return 0;
 }
```
```diff
- ./main:main.c:13: mkdir: No such file or directory
+ ./main:main2.c:13: failed to create directory '/foo/bar': No such file or directory
```
