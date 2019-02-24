From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 18:54:15 +0000
Message-ID: <56227.c466804850@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466804850
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> If you were to apply the same logic to the rest of NixOS then you can argue that `mkOption` needs to shed half of its arguments. Say `apply`, for instance. Why have `apply` when you can define another option and `apply` from one to the other in `config` part of some NixOS module somewhere? Why have `default` when you can have `mkDefault` in `config`? Why have `internal` when you can filter them out in manual's generator?
>
> - `apply` is needed because it's the only way to apply a function to the merged option result, but before it becomes the final value. This becomes useful when you need to change values of an option depending on the options value itself, which otherwise wouldn't be possible.

No, it is not:

```nix
{ config, ... }:
{
  options = {
    a = mkOption {
      # normally
      # apply = thatApplyFunction;
    };
    # but let's define another option instead
    aApplied = mkOption { ... };
  };
  config = {
    # apply to it
    aApplied = thatApplyFunction config.a
    # now you just need to refer to aApplied everywhere instead of a
  };
}

> - `default` is needed because users of modules want to set a default comfortably and bundled with the definition, and we don't want everybody to have to write such a data transformation thing, that would be annoying.

> - `internal` is needed because similarly with `default`, we want to keep this bundled with the definition because that makes sense and is easy to use.

Sure, and I want to set use-flag effects comfortably, which is why I want `extra`.

> The module system and the splicing business is complicated enough already, I'd rather avoid making it even worse. And I'm pretty sure what I'm suggesting isn't as bad as you make it out to be, I'll give it a go myself to see how it will work.

> useModule example

Well, sure, assuming you add a separate explicit option for `extraScope` something like this can be done. But that would introduce a bunch more infra (new options, whole new module) to spare `mkOption` a single `extra`.

> Why is it not acceptable in this PR? Because it's only used in a single place.

In that case, in the current state, making `mkUse` into its own `mkOption` is preferable, IMHO.

But, I guess, I wanted to add an option for `extraScope` eventually anyway (because it is useful by itself sometimes), why not now, I guess. I'll look into it.
