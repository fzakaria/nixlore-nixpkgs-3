From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Sat, 09 Apr 2016 12:56:15 +0000
Message-ID: <13552.c207787392@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-207787392
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to have something like:

``` nix
{ composeFun = f: g:
    if isFunction g then
      y: composeFun (x: g (f x)) y
    else
      f;

  importJSON = x: assert !(isFunction x);
    composeFun builtins.readFile builtins.fromJSON x;
```

Unfortunately, this is not as nice as the `composeList` approach, as this one leaks the `composeFun` recursion, thus we have to assert and check, which adds strictness.
