From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Sat, 25 Jul 2015 07:37:24 +0000
Message-ID: <5623.c124816891@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-124816891
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to find out that one can run this to get all dependencies rooted for GC

```
$ nix-shell . --indirect --add-root .gcroots/dep
```

It is not mentioned in the man page for nix-shell, but I think is worth doing. Unless I am very wrong the

```
$ nix-instantiate . --indirect --add-root `pwd`/shell.drv
$ nix-shell `pwd`/shell.drv
```

trick just adds a gc-root for the drv file, which is not what I would think of when asking for a "gc rooted nix shell environment." Generating the drv file is definitely not the most time consuming part of running `nix-shell` in a clean environment :)
