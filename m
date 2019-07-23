From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add zmq package
Date: Tue, 23 Jul 2019 17:54:21 +0000
Message-ID: <64612.c514316509@nixpkgs.nixlore.dev>
In-Reply-To: <64612@nixpkgs.nixlore.dev>
References: <64612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64612#issuecomment-514316509
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building `emacsPackagesNg.zmq` fails with
> 
> ```
> config.status: error: cannot find input file: `Makefile.in'
> make[1]: *** [Makefile:43: configure] Error 1
> make[1]: Leaving directory '/build/source'
> make: *** [Makefile:55: src/Makefile] Error 2
> builder for '/nix/store/j7cvwzdsfnpkiz3a0i1rw4bijlplxdvq-emacs-zmq-0.10.10.drv' failed with exit code 2
> ```
> 
> In the "Checks" tab of this PR, the build of `emacsPackagesNg` failed with the same error.
> 
> Edit: Thanks for working on this issue by the way :)

Yeah left out the zeromq change. This should fix it:

https://github.com/NixOS/nixpkgs/pull/65049
