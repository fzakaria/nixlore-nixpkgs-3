From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Wed, 23 Aug 2023 10:05:30 +0000
Message-ID: <7307.c1689673234@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-1689673234
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've went really deep into this one after all this time, so I'll document my findings.

I've pushed the changes into https://github.com/cachix/devenv/pull/745, but the crucial bit is here:

https://github.com/cachix/devenv/blob/7bbcb9f53a6c8e0ced952feeb1a01ccff6e362cb/src/modules/languages/python.nix#L13

We wrap LD_LIBRARY_PATH around python interpreter and give it an explicit list of packages it will be able to link from.

This relies on https://github.com/python/cpython/commit/82df3b3071bb003247c33eac4670775e9883c994, which is only present in Python 3.6 or higher. (note for older interpreter I've opened https://github.com/cachix/nixpkgs-python/issues/17 that I plan to address one day).

I've added support for manylinux too, but libraries like `stdc++` still can't be loaded:

```
ld -t -L $(nix-build -A pythonManylinuxPackages.manylinux2014Package)/lib -lstdc++
/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40/bin/ld: cannot find -lstdc++: No such file or directory

ld -t -L $(nix-build -A stdenv.cc.cc.lib)/lib -lstdc++
/nix/store/c50v7bf341jsza0n07784yvzp5fzjpn5-gcc-12.3.0-lib/lib/libstdc++.so
```

If I name it `libstdc++.so` instead of `libstdc++.so.6` in manylinux wheel it works, but I don't understand what's going on.

Last but not least, for `venv` to work we need to merge https://github.com/NixOS/nixpkgs/pull/250935 to pick up the right interpreter.

Using all this the following `devenv.nix` works (on a branch I have, to be 1.0):

```nix
{ pkgs, ... }: {
  packages = [ pkgs.cairo ];

  languages.python = {
    enable = true;
    venv.enable = true;
    venv.requirements = ''
      pillow
    '';
  };
}
```

And test it using `devenv shell python -c "from PIL import Image"`.
