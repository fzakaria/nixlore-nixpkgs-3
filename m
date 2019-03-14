From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Thu, 14 Mar 2019 11:37:55 +0000
Message-ID: <57123.c472815567@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472815567
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Maybe it would be cleaner to support `imports` directive in config?

In fact, this is supported already, config can be a normal NixOS module:

```nix
{ pkgs, ... }:
{
  imports = [
    ./nothing-interesting-here.nix
  ];

  config = {
    checkMeta = true;
    doCheckByDefault = false;
  };
}
```

> Then a) it would be possible to add use-flags thing without amending NixOS code, only `extraScope` needed;

Yes, though I think making a "flake" out of use-flags is undesirable, but that exactly is my plan "C".

> b) it would remove the need to pass list of configs, just pass `config = { imports = cfg.config; }`

Hm, my immediate objections to this would be "but `evalModules` takes a list" and "it would make `types.opaque` handling a bit more complicated", but I'll think about it some more.

> 2. It also not very cool that `pkgs/top-level/default.nix` includes hacky "check only known options".

> The `unknowns` hack is because module system doesn't support partial checks, right?

Yep.

> Yes, I agree this is sole usage, but it may be harder to sell to others.

I think that this hackyness is ok because it is temporary: it will exist only until all the config options are added to `pkgs/top-level/config.nix`. I'm not very exited at the idea of making a generic mechanism for a use case that is designed to be eliminated ASAP.

> Your thoughts about overlays in config are very interesting!

I think so too :] But the actual implementation needs some more work because ATM the fixpoint over pkgs is made too late in `stage.nix` and `config.nix` is fed with the resulting `pkgs` which means that, e.g.

```
{ pkgs, ... }:
{
  config = {
    packageOverrides = _: {
      hello-test = pkgs.hello;
    };
  };
}
```

fails with infinite recursion error.

I'm still considering if I should fix that in this branch or not.
