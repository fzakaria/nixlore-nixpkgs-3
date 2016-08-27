From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cmake` include file search out of sync with a `stdenv` update some time ago
Date: Sat, 27 Aug 2016 17:01:49 +0000
Message-ID: <18042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18042
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `cmake` has a setup-hook that tries to add include search directories listed in `NIX_CFLAGS_COMPILE` using `-I` to `CMAKE_INCLUDE_PATH` so that `cmake` can find the headers when running `FIND_PACKAGE` directive.

Unfortunately, that hook is out of sync with stdenv that currently uses `-isystem /path/to/include/dir/` format.

I have added approximately this code to one package:

``` sh
preConfigure = ''
    include=
    for i in $NIX_CFLAGS_COMPILE; do
      if test -n "$include" && test -d "$i"; then
        export CMAKE_INCLUDE_PATH="$CMAKE_INCLUDE_PATH''${CMAKE_INCLUDE_PATH:+:}$i"
      fi;
      if test "x$i" = "x-isystem"; then
        include=1
      else
        include=
      fi
    done
'';
```

I think something like that is needed in the `cmake` setup hook, but the question is «when» and «in which branch» (given the talk of `release-16.09` branch deadline approaching).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18042
