From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] MariaDB on OS X
Date: Wed, 30 Apr 2014 15:13:55 +0000
Message-ID: <2453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2453
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these patches I can build and run MariaDB on OS X.  Most are copied from the mysql5.5 build, but I did have to remove some asm code, otherwise I get the error

```
[ 15%] Building C object mysys/CMakeFiles/mysys.dir/my_context.c.o
.../nix-build-mariadb-10.0.10.drv-1/mariadb-10.0.10/mysys/my_context.c:207:Unknown pseudo-op: .cfi_escape
.../nix-build-mariadb-10.0.10.drv-1/mariadb-10.0.10/mysys/my_context.c:207:Rest of line ignored. 1st junk character valued 48 (0).
make[2]: *** [mysys/CMakeFiles/mysys.dir/my_context.c.o] Error 1
```

I did not investigate fully. Perhaps on OS X a different assembler is used?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2453
base-commit: b8fca7b38c38fe28dc8bfe3d3e566581f296e03a
