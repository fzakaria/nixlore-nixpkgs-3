From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libbsd-0.10.0 broken on macOS
Date: Sun, 13 Oct 2019 12:37:47 +0000
Message-ID: <71081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71081
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the update broke the `darwin` patch. I'd update this myself, except that it's not clear how the patch is generated.

Log:
```
unpacking sources
unpacking source archive /nix/store/vxbgcw37l12m984kfhrzfjydbils6fjx-libbsd-0.10.0.tar.xz
source root is libbsd-0.10.0
setting SOURCE_DATE_EPOCH to timestamp 1565277046 of file libbsd-0.10.0/ChangeLog
patching sources
applying patch /nix/store/lff6qg1mcldsf3zmf1n498w28bm42iqp-darwin.patch
patching file configure.ac
Hunk #1 FAILED at 51.
Hunk #2 succeeded at 169 (offset 26 lines).
1 out of 2 hunks FAILED -- saving rejects to file configure.ac.rej
patching file include/bsd/string.h
patching file src/Makefile.am
Hunk #1 succeeded at 65 with fuzz 2 (offset 9 lines).
patching file src/fpurge.c
patching file src/funopen.c
patching file src/hash/sha512.h
patching file src/hash/sha512c.c
patching file src/local-link.h
Hunk #1 FAILED at 27.
1 out of 1 hunk FAILED -- saving rejects to file src/local-link.h.rej
patching file src/nlist.c
Hunk #2 succeeded at 281 (offset 15 lines).
patching file src/readpassphrase.c
patching file src/setproctitle.c
Hunk #1 succeeded at 33 with fuzz 2 (offset 1 line).
Hunk #2 FAILED at 284.
1 out of 2 hunks FAILED -- saving rejects to file src/setproctitle.c.rej
patching file src/strlcat.c
patching file src/strlcpy.c
patching file src/strmode.c
patching file src/unvis.c
Hunk #1 FAILED at 565.
1 out of 1 hunk FAILED -- saving rejects to file src/unvis.c.rej
patching file src/vis.c
Hunk #1 FAILED at 723.
1 out of 1 hunk FAILED -- saving rejects to file src/vis.c.rej
builder for '/nix/store/8008h29wnacb3nsllrrxz30x3h3d99f9-libbsd-0.10.0.drv' failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71081
