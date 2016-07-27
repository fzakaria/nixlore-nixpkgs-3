From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Wed, 27 Jul 2016 14:25:23 +0000
Message-ID: <16570.c235601459@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-235601459
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed down the problem: your `packed-ref` file is just very big (900KB whereas mine is more like 13KB) so the `stringSplit` operations craps out:
```
$ nix-instantiate --eval --expr 'with import <nixpkgs> {}; with builtins; with lib; splitString "\n" (readFile ./packed-refs)' 
error: stack overflow (possible infinite recursion)
```
To be fair there's a warning in the comment above `splitString`:
``` nix
  /* Cut a string with a separator and produces a list of strings which
     were separated by this separator.

     NOTE: this function is not performant and should never be used.
```
