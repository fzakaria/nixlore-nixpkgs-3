From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Fri, 29 Dec 2017 01:26:02 +0000
Message-ID: <33106.c354384340@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354384340
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here is another patch on top of the same commit, doesn't stack with the patch above, be careful when applying and double check that line with `return remove()` is deleted.
```
diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
index 989daadce3c..a09df9e8680 100644
--- a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
+++ b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
@@ -73,7 +73,8 @@ void spit(const char *path, char *fmt, ...) {
 
 int nftw_remove(const char *path, const struct stat *sb, int type,
                 struct FTW *ftw) {
-  return remove(path);
+  g_printerr("%s, %lu\n", path, sb->st_dev);
+  return 0;
 }
 
 int main(gint argc, gchar **argv) {
@@ -133,7 +134,7 @@ int main(gint argc, gchar **argv) {
       g_perror("waitpid");
 
     if (nftw(prefix, nftw_remove, getdtablesize(),
-             FTW_DEPTH | FTW_MOUNT | FTW_PHYS) < 0)
+             0) < 0)
       g_perror("nftw");
 
     if (WIFEXITED(status))

```
Output:
```
/tmp/chrootenvPHJ9BZ, 27
/tmp/chrootenvPHJ9BZ/boot, 27
/tmp/chrootenvPHJ9BZ/home, 27
/tmp/chrootenvPHJ9BZ/dev, 27
/tmp/chrootenvPHJ9BZ/proc, 27
/tmp/chrootenvPHJ9BZ/sys, 27
/tmp/chrootenvPHJ9BZ/run, 27
/tmp/chrootenvPHJ9BZ/tmp, 27
/tmp/chrootenvPHJ9BZ/var, 27
/tmp/chrootenvPHJ9BZ/root, 27
/tmp/chrootenvPHJ9BZ/nix, 27
/tmp/chrootenvPHJ9BZ/host, 27
```
