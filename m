From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Fri, 29 Dec 2017 01:21:23 +0000
Message-ID: <33106.c354384017@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354384017
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another test. I've applied this patch on top of be611fda4bbad6ea0e08c4bd99e52e2c21ac13ab, I attach the output that I get.

```
diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
index 989daadce3c..b87445aeb43 100644
--- a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
+++ b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
@@ -73,6 +73,7 @@ void spit(const char *path, char *fmt, ...) {
 
 int nftw_remove(const char *path, const struct stat *sb, int type,
                 struct FTW *ftw) {
+  g_printerr("%s, %lu\n", path, sb->st_dev);
   return remove(path);
 }
 ```

```
/tmp/chrootenvG3RVBZ/boot, 27
/tmp/chrootenvG3RVBZ/home, 27
/tmp/chrootenvG3RVBZ/dev, 27
/tmp/chrootenvG3RVBZ/proc, 27
/tmp/chrootenvG3RVBZ/sys, 27
/tmp/chrootenvG3RVBZ/run, 27
/tmp/chrootenvG3RVBZ/tmp, 27
/tmp/chrootenvG3RVBZ/var, 27
/tmp/chrootenvG3RVBZ/root, 27
/tmp/chrootenvG3RVBZ/nix, 27
/tmp/chrootenvG3RVBZ/host, 27
/tmp/chrootenvG3RVBZ, 27
```
