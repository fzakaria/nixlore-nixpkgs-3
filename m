From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Thu, 28 Dec 2017 15:56:10 +0000
Message-ID: <33106.c354310010@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354310010
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan: It still doesn't cross boundaries:
```
#define _GNU_SOURCE

#include <stdio.h>
#include <string.h>
#include <unistd.h>

#include <ftw.h>

#include <sys/mount.h>

void spit(const char *path, char *fmt, ...) {
  va_list args;
  va_start(args, fmt);

  FILE *f = fopen(path, "w");
  vfprintf(f, fmt, args);
  fclose(f);
}

int nftw_print(const char *path, const struct stat *sb, int type,
	       struct FTW *ftw) {
  printf("%s: %lu\n", path, sb->st_dev);
  return 0;
}

int main() {
  char *prefix = strdup("/tmp/chrootenvXXXXXX");

  prefix = mkdtemp(prefix);

  chmod(prefix, 0755);

  uid_t uid = getuid();
  gid_t gid = getgid();

  unshare(CLONE_NEWNS | CLONE_NEWUSER);

  spit("/proc/self/setgroups", "deny");
  spit("/proc/self/uid_map", "%d %d 1", uid, uid);
  spit("/proc/self/gid_map", "%d %d 1", gid, gid);

  chdir(prefix);

  mkdir("bin", 0755);
  mount("/bin", "bin", "bind", MS_BIND | MS_REC, NULL);

  FILE *f = fopen("example", "w");
  fclose(f);

  nftw(".", nftw_print, getdtablesize(), FTW_DEPTH | FTW_MOUNT | FTW_PHYS);
}
```
Try compiling this, it will only list `./example`, `./bin` and `.`.  It will do that even if I pass no flags to `nftw` at all (`0` instead of `FTW_DEPTH | FTW_MOUNT | FTW_PHYS`). I've checked if `mount` fails, and it doesn't.
