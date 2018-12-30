From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: groff PDF driver is broken
Date: Sun, 30 Dec 2018 00:34:21 +0000
Message-ID: <53056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53056
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/27305, using the pdf driver broke: 

```
> nix-shell -p groff.out groff.perl
[nix-shell:~]$ man --troff-device=pdf man
groff: can't find `DESC' file
groff:fatal error: invalid device `pdf'
/run/current-system/sw/bin/man: command exited with status 3: /nix/store/bdjpyk4h2r9fjj1d8z5c9dfgdr1ydb8k-man-db-2.7.5/libexec/man-db/zsoelim | /nix/store/bdjpyk4h2r9fjj1d8z5c9dfgdr1ydb8k-man-db-2.7.5/libexec/man-db/manconv -f UTF-8:ISO-8859-1 -t UTF-8//IGNORE | preconv -e UTF-8 | tbl | groff -mandoc -Tpdf
```

`strace` tells the reason:

```
[nix-shell:~]$ strace -e trace=file groff -T pdf $(man --where man) 2>&1 | grep DESC
openat(AT_FDCWD, "/nix/store/nsqkggfg6akqpga6im273zdhmisc3pnp-groff-1.22.3/share/groff/site-font/devpdf/DESC", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nsqkggfg6akqpga6im273zdhmisc3pnp-groff-1.22.3/share/groff/1.22.3/font/devpdf/DESC", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/lib/font/devpdf/DESC", O_RDONLY) = -1 ENOENT (No such file or directory)
groff: can't find `DESC' file
```

The `perl` output is not searched by `groff`.

cc @therealpxc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53056
