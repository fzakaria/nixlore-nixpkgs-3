From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Wed, 02 Oct 2019 21:49:53 +0000
Message-ID: <70138.c537696622@nixpkgs.nixlore.dev>
In-Reply-To: <70138@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#issuecomment-537696622
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow! @arcnmx asked why setting `_module.args.bar = throw "Bar evaluated!"` would throw even when `bar` wasn't supposed to be evaluated. Here's a reproducible example:
```nix
with import <nixpkgs/lib>;
(evalModules {
  modules = [
    ({ foo, bar, ... }: {
      config._module.args = {
        foo = "Value of foo";
        bar = throw "Bar evaluated!";
      };
    })
  ];
}).config._module.args.foo
```
Well turns out `args` is defined as an `attrsOf`! With `lazyAttrsOf` this is no problem anymore, and I think this can be the first justified use of `lazyAttrsOf` in nixpkgs (especially since it doesn't make sense to have `mkIf false` on such a value).
