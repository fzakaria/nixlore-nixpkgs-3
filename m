From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gnustep-make on osx 10.12
Date: Thu, 10 Aug 2017 17:55:51 +0000
Message-ID: <27946.c321626721@nixpkgs.nixlore.dev>
In-Reply-To: <27946@nixpkgs.nixlore.dev>
References: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946#issuecomment-321626721
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the configure script is trying to run this conftest program:
```
#include <stdio.h>
int
main ()
{
FILE *f = fopen ("conftest.out", "w");
 return ferror (f) || fclose (f) != 0;

  ;
  return 0;
}
```
Output from it I get is:
```
[nix-shell:/tmp/gnustep/gnustep-make-2.6.8]$ ./conftest
Killed: 9
```
Maybe related to https://github.com/NixOS/nixpkgs/pull/28050#issuecomment-321359222?

/cc @LnL7
