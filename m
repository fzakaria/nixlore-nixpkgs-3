From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RAxML: init at 8.2.11 (SSE3 & MPI)
Date: Fri, 02 Feb 2018 16:42:27 +0000
Message-ID: <34531.c362638238@nixpkgs.nixlore.dev>
In-Reply-To: <34531@nixpkgs.nixlore.dev>
References: <34531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34531#issuecomment-362638238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34531&attempt_id=none)

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
rm -f *.o raxmlHPC-MPI
mpicc  -D_WAYNE_MPI -D_GNU_SOURCE -fomit-frame-pointer -funroll-loops -O2  -msse   -c -o axml.o axml.c
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
make: *** [<builtin>: axml.o] Error 1
builder for '/nix/store/8ycsz9hkp5aw4prl19pxrw3ddy1gvkjc-RAxML-8.2.11.drv' failed with exit code 2
error: build of '/nix/store/8ycsz9hkp5aw4prl19pxrw3ddy1gvkjc-RAxML-8.2.11.drv' failed
```
