From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda doesn't work ("relocation error: /usr/lib/libc.so")
Date: Wed, 24 Oct 2018 20:48:59 +0000
Message-ID: <48780.c432822630@nixpkgs.nixlore.dev>
In-Reply-To: <48780@nixpkgs.nixlore.dev>
References: <48780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48780#issuecomment-432822630
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have worked for me, with the minor caveat that I had to run `conda-shell-${version}` instead of just `conda-shell`.

```
λ brh nixpkgs →  conda-shell-4.3.31
[bhipple@brh: ~/src/nixpkgs]$ conda-install
PREFIX=/home/bhipple/.conda
installing: python-3.6.3-h6c0c0dc_5 ...
Python 3.6.3 :: Anaconda, Inc.
installing: ca-certificates-2017.08.26-h1d4fec5_0 ...
installing: conda-env-2.6.0-h36134e3_1 ...
installing: libgcc-ng-7.2.0-h7cc24e2_2 ...
...
installation finished.

[bhipple@brh: ~/src/nixpkgs]$ conda install spyder
Fetching package metadata ...........
Solving package specifications: .

Package plan for installation in environment /home/bhipple/.conda:

The following NEW packages will be INSTALLED:

    alabaster:                0.7.12-py36_0
...
Proceed ([y]/n)?
```

I have a suspicion that your `~/.conda` is mixing binaries built/intsalled inside the shell and outside the shell, e.g. mixing a `glibc` from nix and a `glibc` from Continuum.  If you `rm` or `mv` it to a backup location and try from scratch does it work?
```
