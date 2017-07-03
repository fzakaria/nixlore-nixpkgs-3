From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Include darwin in isUnix
Date: Mon, 03 Jul 2017 13:01:47 +0000
Message-ID: <27089.c312639680@nixpkgs.nixlore.dev>
In-Reply-To: <27089@nixpkgs.nixlore.dev>
References: <27089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27089#issuecomment-312639680
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a darwin machine to test on, but

before:
```
➜  nixpkgs git:(master) nix-instantiate -A readline --argstr system x86_64-darwin
error: Package ‘readline-6.3p08’ in ‘/cygdrive/c/Users/David/git/nixpkgs/pkgs/development/libraries/readline/6.3.nix:38’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

after:
```
➜  nixpkgs git:(darwin-fix) nix-instantiate -A readline --argstr system x86_64-darwin
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/v2irshgcwdh3gf8hj60ahkz1z80h8vns-readline-6.3p08.drv
```
