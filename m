From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 06:16:07 +0000
Message-ID: <15095.c216114459@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216114459
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I don't think you have recompute `auto` every time, and can do away with `app`. Here's my rendition:

``` nix
  let # for colors
  callRecPackagesWith = autoArgs: fn: origArgs:
    let
      f = if builtins.isFunction fn then fn else import fn;
      auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
      go = rattrs: args: allArgs:
        lib.fix (self:
          rattrs (f args self)
            // { override = newArgs: go rattrs (args // newArgs) (allArgs // newArgs); }
            // { extend = extFn: go
                   (let fnArgs = builtins.functionArgs extFn;
                        auto = if fnArgs == {} then allArgs else builtins.intersectAttrs fnArgs allArgs;
                    in lib.extends (extFn auto) rattrs)
                   args 
                   allArgs;
               }
        );
    in go (self: self) (auto // origArgs) (autoArgs // origArgs);

  fn = { foo, bar, baz, quux }: self: { inherit foo bar baz quux; };
  crp = callRecPackagesWith { foo = "foo"; bar = "bar"; baz = "baz"; quux = "quux"; };
  a = crp fn { foo = "AAA"; };
  b = a.override { bar = "BBB"; };
  c = b.extend ({bar}: self: super: { baz = super.baz + " CCC"; quux = bar + " quux"; });
  d = c.override { baz = "DDD"; };
  e = d.extend (params: self: super: { fnord = "fnord " + params.baz; baz = "bazinga"; });
```

```
nix-repl> :l ./lib
Added 322 variables.

nix-repl> a
{ bar = "bar"; baz = "baz"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> b
{ bar = "BBB"; baz = "baz"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "quux"; }

nix-repl> c
{ bar = "BBB"; baz = "baz CCC"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "BBB quux"; }

nix-repl> d
{ bar = "BBB"; baz = "DDD CCC"; extend = «lambda»; foo = "AAA"; override = «lambda»; quux = "BBB quux"; }

nix-repl> e
{ bar = "BBB"; baz = "bazinga"; extend = «lambda»; fnord = "fnord DDD"; foo = "AAA"; override = «lambda»; quux = "BBB quux"; }
```

That's probably a little overkill, and probably pretty slow... but it's definitely interesting.
