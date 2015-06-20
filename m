From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openpyxl: init at 2.2.4
Date: Sat, 20 Jun 2015 04:38:38 +0000
Message-ID: <8425.c113709166@nixpkgs.nixlore.dev>
In-Reply-To: <8425@nixpkgs.nixlore.dev>
References: <8425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8425#issuecomment-113709166
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TravisCI build fails with message:

```
No output has been received in the last 10 minutes, this potentially indicates a stalled build or something wrong with the build itself.

The build has been terminated
```

I developed/tested on a branch from the latest nixos-unstable. `nix-build -A python34Packages.openpyxl -A python33Packages.openpyxl -A python27Packages.openpyxl -A pypyPackages.openpyxl /home/leroy/git/nixpkgs/` ran just fine.

Now that I've rebased the commits against current master, I'm running the `nix-build` command again and it is taking much longer due to PyPy being built:

```
====================================================================

Building a regular (jitting) version of PyPy, using CPython.

This takes around 2 hours and 4.5 GB of RAM.
```

There isn't much terminal output either. Could this be the cause of the TravisCI build failure?
