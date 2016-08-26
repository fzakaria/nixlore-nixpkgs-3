From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 15:08:53 +0000
Message-ID: <17902.c242762197@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242762197
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. With the new upstream/master I now get the following for: `nix-env -f $NIXPKGS -iA python35Packages.dbus-python`

```
checking for python version... (cached) 3.5
checking for python platform... (cached) darwin
checking for python script directory... (cached) ${prefix}/lib/python3.5/site-packages
checking for python extension module directory... (cached) ${exec_prefix}/lib/python3.5/site-packages
checking for headers required to compile python extensions... ./configure: line 13564: which: command not found
found
checking for libraries required to embed python... ./configure: line 13597: which: command not found
no
configure: error: Python libs not found. Windows and Darwin require Python modules to be explicitly linked to libpython.
builder for ‘/nix/store/w7ym9zy0p4nrzjikbsr42anica4j28di-pygobject-3.20.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/xdqjpc12v7qq2qhvp9yp731drhp9wj87-dbus-python-1.2.4.drv’: 1 dependencies couldn't be built
```

Building pygobject3 fails.
