From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenJDK pollution
Date: Tue, 10 Sep 2013 08:55:58 +0000
Message-ID: <951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/951
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenJDK package installs things at top-level in $out that don't belong there:

```
-r--r--r--  1 root root     1503 Jan  1  1970 ASSEMBLY_EXCEPTION
dr-xr-xr-x  2 root root     4096 Jan  1  1970 bin
dr-xr-xr-x 10 root root     4096 Jan  1  1970 demo
dr-xr-xr-x  3 root root     4096 Jan  1  1970 include
dr-xr-xr-x  4 root root     4096 Jan  1  1970 jre
dr-xr-xr-x  2 root root     4096 Jan  1  1970 lib
-r--r--r--  1 root root    19263 Jan  1  1970 LICENSE
lrwxrwxrwx  1 root root        9 Jan  1  1970 man -> share/man
-r--r--r--  1 root root       80 Jan  1  1970 release
dr-xr-xr-x  7 root root     4096 Jan  1  1970 sample
dr-xr-xr-x  3 root root     4096 Jan  1  1970 share
-r--r--r--  1 root root 22547785 Jan  1  1970 src.zip
-r--r--r--  1 root root   172252 Jan  1  1970 THIRD_PARTY_README
```

I.e. `ASSEMBLY_EXCEPTION`, `demo`, `jre`, `LICENSE`, `release`, `sample`, `src.zip` and `THIRD_PARTY_README`. Do we actually need `demo`, `sample` and `src.zip`?

Also, I notice that there is some duplication in $out/jre, e.g. $out/jre/bin contains binaries that are also in $out/bin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/951
