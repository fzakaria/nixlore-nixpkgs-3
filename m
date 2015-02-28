From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Sat, 28 Feb 2015 20:21:10 +0000
Message-ID: <5623.c76544012@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-76544012
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @bennofs pointed out on IRC, you can use nix-instantiate to create the environment, and nix-shell to load it:

```
$ nix-instantiate . --indirect --add-root `pwd`/shell.drv
$ nix-shell `pwd`/shell.drv
```

That seems like an elegant replacement for myEnvFun. I'll work on the wiki a bit more to provide some examples and mention some useful environment variables etc.
