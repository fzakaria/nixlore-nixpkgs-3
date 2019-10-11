From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Fri, 11 Oct 2019 19:59:49 +0000
Message-ID: <70986.c541204088@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-541204088
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been digging into this some more. I believe a reasonable way forward would be to patch the [`get_python_executable` function](https://github.com/spyder-ide/spyder/blob/3.x/spyder/utils/misc.py#L156) in `spyder/utils/misc.py`, as I believe it provides the [default python program for launching the kernel](https://github.com/spyder-ide/spyder/blob/3.x/spyder/utils/ipython/kernelspec.py#L37), to return the path to a nix appropriately wrapped python.

A further idea  would be to make the package set this kernel uses be specified as a package argument (either by specifying the entire thing or a package selection lambda) so users can specify the package set they want to use inside of spyder.

The downside would be you would get an entire new spyder install when you changed the package set. There doesn't seem to be any way to specify it on the command line though. The function could be patched to use an environment variable though, which would make it possible to make top-level `spyder3` just a wrapper that sets this environment variable and then calls the real `spyder3`.

Anyways, should probably worry about walking before running.
