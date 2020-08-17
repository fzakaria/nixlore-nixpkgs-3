From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 17 Aug 2020 14:55:12 +0000
Message-ID: <85103.rc471535786@nixpkgs.nixlore.dev>
In-Reply-To: <85103.rc471471836@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.rc471471836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r471535786
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
> @@ -0,0 +1,294 @@
> [...]
> +            ;
> +            hasInputs = pkg.buildInputs != [] || pkg.propagatedBuildInputs != [];
> +          in
> +            if !(inEncyclopedia pkg) && hasInputs then
> +              let
> +                # From some reason, pkg == knownPkg doesn't work :/ don't know
> +                # why... Never the less this should be good enough
> +                deeperPkgs = builtins.filter notInEncyclopedia (pkg.buildInputs ++ pkg.propagatedBuildInputs);

`libinput` not only has a certain python environment in it's `buildInputs`, it also references this python env at `${libinput.bin}/libexec/libinput/libinput-measure-fuzz`. Note it's the `bin` output, not the more widely linked against `out` output.

> we do not want everything that links against libinput to have pyudev as dependency.

Agreed. The current design suffers from the inability to distinguish between `libinput` specified in a drv's `buildInputs`, vs `libinput.out` (and not `libinput.bin`) referenced by a drv. With the ability to distinguish between the two, `wrapGenric` should be capable of knowing not to add python related env vars to a wrapper, if it's only `libinput.out` that's referenced.

This issue naturally relates to the [unresolved questions of the RFC](https://github.com/doronbehar/rfcs/blob/declarative-wrappers/rfcs/0075-declarative-wrappers.md#unresolved-questions).
