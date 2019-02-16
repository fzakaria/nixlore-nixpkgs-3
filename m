From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual Ch. 6 Package management ambiguous examples
Date: Sat, 16 Feb 2019 08:02:55 +0000
Message-ID: <55556.c464309857@nixpkgs.nixlore.dev>
In-Reply-To: <55556@nixpkgs.nixlore.dev>
References: <55556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55556#issuecomment-464309857
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Frederik says, you really need to understand [Nix syntax](https://nixos.org/nix/manual/#ch-expression-language) before trying to tackle anything using it.

Most importantly is the fact that there are no free variables – you can only access the variables that are defined using `let` expression inside the body after `in`, or function arguments inside the function body, or attributes of a record inside the body of `with` expression.

> ```
> { config, pkgs, ... }:
> 
> {
>   environment.systemPackages = [
>     nixos.firefox
>   ];
> }
> ```

As you can see, there is no `with` expression, nor is there a `let` binding, nor is there a `nixos` among the function arguments, therefore the name/attribute/variable is missing:

> ```
> error: attribute 'nixos' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:163:28
> ```

-----

The `nixos.` prefix in the `nix-env` output is only relevant to `nix-env` (imperative package management). Personally, I would just remove the `nix-env` mention from declarative section and direct users to [list of packages](https://nixos.org/nixos/packages.html).

> 1. What does `nixos.packagename` require in order to be valid syntax? When would I use this?

It refers to the fact that `packagename` attribute is part of `pkgs` in a channel named `nixos`. Conveniently, the `pkgs` argument passed to the NixOS configuration also commonly points to the `pkgs` attribute in `nixos` channel so you can access the package through `pkgs.packagename` in the configuration expression. Note that the channels hide a lot of magic and this might not be true in a general case (e.g. if you change the `NIX_PATH` or pass `-I` arguments to `nixos-rebuild`).

> It is not apparent to the reader that the writer excluded the required `environment = {` line before the `systemPackages` line. To make this even more confusing, the `systemPackages` statement uses a `with pkgs` statement, which has zero explanation.

This can be assumed from context (there is only single [`systemPackages`](https://nixos.org/nixos/options.html#systempackages) attribute) but for clarity it should probably contain the `environment` parent. `with` is again part of Nix syntax and user should be familiar with it. `pkgs` is expected to be passed to `nixos-configuration` as an argument, yet another idiom.
