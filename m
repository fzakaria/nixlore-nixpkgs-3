From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Mon, 01 Jan 2018 00:57:01 +0000
Message-ID: <33106.c354631156@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354631156
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to apply the following patch on top of master:
```
diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
index c03a1710f45..e4ee66dbd16 100644
--- a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
+++ b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
@@ -70,7 +70,7 @@ void spit(const char *path, char *fmt, ...) {
 
 int nftw_remove(const char *path, const struct stat *sb, int type,
                 struct FTW *ftw) {
-  return remove(path);
+  g_message("%s: %lu", path, sb->st_dev);
 }
 
 int main(gint argc, gchar **argv) {
@@ -125,8 +125,7 @@ int main(gint argc, gchar **argv) {
     int status;
 
     fail_if(waitpid(cpid, &status, 0) != cpid);
-    fail_if(nftw(prefix, nftw_remove, getdtablesize(),
-                 FTW_DEPTH | FTW_MOUNT | FTW_PHYS));
+    fail_if(nftw(prefix, nftw_remove, getdtablesize(), 0));
 
     if (WIFEXITED(status))
       return WEXITSTATUS(status);

```
Build with:
```
nix-build -E "with import <nixpkgs> {}; callPackage ./pkgs/build-support/build-fhs-userenv/chrootenv { }"
```
Output:
```
** Message: /tmp/chrootenvP79BCZ: 27
** Message: /tmp/chrootenvP79BCZ/boot: 27
** Message: /tmp/chrootenvP79BCZ/home: 27
** Message: /tmp/chrootenvP79BCZ/dev: 27
** Message: /tmp/chrootenvP79BCZ/proc: 27
** Message: /tmp/chrootenvP79BCZ/sys: 27
** Message: /tmp/chrootenvP79BCZ/run: 27
** Message: /tmp/chrootenvP79BCZ/tmp: 27
** Message: /tmp/chrootenvP79BCZ/var: 27
** Message: /tmp/chrootenvP79BCZ/root: 27
** Message: /tmp/chrootenvP79BCZ/nix: 27
** Message: /tmp/chrootenvP79BCZ/host: 27
```
This seems to be done at kernel level. It seems to me that directories are iterated through only inside the mount namespace (i.e. in the child process), and not outside of it, although that doesn't explain why I can't reproduce it anyway.
