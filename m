From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 08:41:26 +0000
Message-ID: <56227.c466749350@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466749350
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil

> It's a bit weird to have one `feature` attribute getting put into `Whether to enable ${args.feature} support for nixpkgs packages.`, accepts values like "X11", and another `feature` attribute getting put into `Whether to ${args.feature} while evaluating nixpkgs.`, accepting values like "run foobar". It might make sense to give them a different name, the latter one could be renamed to `action`.

All of them are defined and used in a single file, so their definitions are pretty hard to miss, IMHO. In any case, `action` doesn't sound quite right either in this context, IMHO.

> +          gtk3Support = false;
> +          gtk2 = null;
> +          gtk3 = null;
>
> I think we should change nixpkgs to use a single variant throughout, but this could be done in a future PR.

Yep.

> +    # Anything extra.
> +    extra ? null
>
> This is an unnecessarily hacky way to get the functionality you're implementing with it. If you need additional module settings when options have a certain value, use a proper module for that instead of abusing mkOption's arguments.

> Or just write it as a normal module, with additional config being applied in the config section.

If I were to generate those things in `config` part of the module then the whole thing will get really ugly real soon because use-flags will become non-local to their effects.

> Do to this you'll need to do a data transformation for `config.nix`, changing all the `foo = mkUse { ... }` into a list of modules that each define the option and do the extra things.

If you were to apply the same logic to the rest of NixOS then you can argue that `mkOption` needs to shed half of its arguments. Say `apply`, for instance. Why have `apply` when you can define another option and `apply` from one to the other in `config` part of some NixOS module somewhere? Why have `default` when you can have `mkDefault` in `config`? Why have `internal` when you can filter them out in manual's generator?

I think one `extra` argument buys a lot of clarity and locality there. If you think `mkOption` MUST not have such an `extra` thing, then, sure, I can just add `_type = "option"` by hand in `config.nix`. Though I see no benefit to that.

> changing all the `foo = mkUse { ... }` into a list of modules that each define the option and do the extra things

Just imagining such code makes me shiver.

> +  imports = [
> +    (mkAliasOptionModule [ "use" "x11" ] [ "use" "X" ])
>
> I don't think we need to introduce preliminary aliases. We can always add them later if they're really wanted.

This was added for testing purposes, you'd be surprised how many bugs this single line uncovered. :) I can remove it from the final version if desired, but I'd rather keep it, `x11` is a cute alias, IMHO.

> +    modules = [
> +      (import ./config.nix)
>
> Same as `modules = [ ./config.nix ... `

Yep, that would be better. Will do.
