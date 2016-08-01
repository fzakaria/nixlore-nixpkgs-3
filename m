From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Mon, 01 Aug 2016 15:56:05 +0000
Message-ID: <17428.c236623178@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-236623178
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a strange problem. The following works
```
$ nix-shell -E 'with import <nixpkgs> {}; (pkgs.pythonNew.cpython27.withPackages (ps: [ps.py])).env' -I nixpkgs=~/Code/libraries/nixpkgs
```
but when I call with any Python 3.x interpreter I get
```
$ nix-shell -E 'with import <nixpkgs> {}; (pkgs.pythonNew.cpython35.withPackages (ps: [ps.py])).env' -I nixpkgs=~/Code/libraries/nixpkgs
these derivations will be built:
  /nix/store/mwshhi78jabxskfxbw51lid90maz9ls0-python3-3.5.2-env.drv
building path(s) ‘/nix/store/x2skcfchcin4ndiyhivvcqvzlpbl1hsz-python3-3.5.2-env’
collision between `/nix/store/06af6d830iawfqbla1vjzckpzmyqswvi-python3-3.5.2/bin/easy_install-3.5' and `/nix/store/f0spcxz7h00mncf3gn8x81ng46vhdzl2-python3.5m-setuptools-19.4/bin/easy_install-3.5'
builder for ‘/nix/store/mwshhi78jabxskfxbw51lid90maz9ls0-python3-3.5.2-env.drv’ failed with exit code 25
error: build of ‘/nix/store/mwshhi78jabxskfxbw51lid90maz9ls0-python3-3.5.2-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
It does work correctly with `pypy27`.
