From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Sat, 16 Feb 2019 21:30:10 +0000
Message-ID: <33106.c464387624@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-464387624
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko I've been seeing this occasionally (like once every couple of hundred runs) and I've been trying to track it down, just got some nice log output. Here's my modified `chrootenv.c`:

```C
int nftw_remove(const char *path, const struct stat *sb, int type,
                struct FTW *ftw) {
  g_message("%s: %lu [%d]", path, sb->st_dev, type);
  if (type == FTW_DP) {
    GError* error;
    GDir* dir = g_dir_open(path, 0, &error);
    const gchar* filename;
    while ((filename = g_dir_read_name(dir))) {
      printf("%s - %s\n", path, filename);
    }
  }
  return remove(path);
}
```
(so the above prints the path and then anything inside of it if it's a directory)
Here's my log output:
```
** Message: 13:04:29.710: /tmp/chrootenv2QXFXZ/usr: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/sbin: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/lib64: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/lib32: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/lib: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/etc: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/bin: 44 [4]
** Message: 13:04:29.712: /tmp/chrootenv2QXFXZ/host: 44 [5]
** Message: 13:04:29.756: /tmp/chrootenv2QXFXZ/tmp: 44 [5]
** Message: 13:04:29.780: /tmp/chrootenv2QXFXZ/home: 44 [5]
** Message: 13:04:29.799: /tmp/chrootenv2QXFXZ/proc: 44 [5]
** Message: 13:04:29.826: /tmp/chrootenv2QXFXZ/var: 44 [5]
** Message: 13:04:29.849: /tmp/chrootenv2QXFXZ/dev: 44 [5]
** Message: 13:04:29.877: /tmp/chrootenv2QXFXZ/sys: 44 [5]
** Message: 13:04:29.906: /tmp/chrootenv2QXFXZ/root: 44 [5]
** Message: 13:04:29.936: /tmp/chrootenv2QXFXZ/opt: 44 [5]
** Message: 13:04:29.959: /tmp/chrootenv2QXFXZ/boot: 44 [5]
** Message: 13:04:29.992: /tmp/chrootenv2QXFXZ/open-data: 44 [5]
** Message: 13:04:30.022: /tmp/chrootenv2QXFXZ/keybase: 44 [5]
** Message: 13:04:30.049: /tmp/chrootenv2QXFXZ/lost+found: 44 [5]
** Message: 13:04:30.069: /tmp/chrootenv2QXFXZ/run: 44 [5]
** Message: 13:04:30.099: /tmp/chrootenv2QXFXZ/srv: 44 [5]
** Message: 13:04:30.140: /tmp/chrootenv2QXFXZ/nix: 44 [5]
** Message: 13:04:30.176: /tmp/chrootenv2QXFXZ/mnt: 44 [5]
** Message: 13:04:30.195: /tmp/chrootenv2QXFXZ: 44 [5]
/tmp/chrootenv2QXFXZ - open-data

** (process:2537): ERROR **: 13:04:30.196: main: nftw(prefix, nftw_remove, getdtablesize(), FTW_DEPTH | FTW_MOUNT | FTW_PHYS): Directory not empty
Trace/breakpoint trap (core dumped)
```

It looks like `remove` was being called on the root of the chroot but the directory `open-data` was still inside of it! (this is a directory that sits at my root directory `/open-data`, it's just a mounted 4TB ext4 HDD).

But from the logs remove was already called on `open-data`! And it returned successfully since we return and check the error code (I assume).

So is this just an issue about calling `sync` after a `remove`?
hmm...
