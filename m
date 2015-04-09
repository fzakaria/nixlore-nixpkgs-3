From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Thu, 09 Apr 2015 19:56:16 +0000
Message-ID: <7272.c91341084@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-91341084
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this precise example, the default value can be moved as an option definition, either by declaring a specific option for it, or as follow:

```
{ config, pkgs, lib, rg_path, ... }:

let
  rgpkg = import "${rg_path}/default.nix" {};
in

{
  […]

  _module.args.rg_path = mkDefault "/root/src/rg";
  environment.systemPackages = with pkgs; [
    […]
    rgpkg
  ];

  […]
}
```

In general, this is not possible today as we have no equivalent to returning a value equivalent to the absence of an attribute.  More over, we cannot solve this when we generate the attribute set arguments, as this would imply that we already have to result of the evaluation of the module that we are trying to call.

This is indeed a regression if the arguments are used to decide which imports are used.  If we want to solve this case, then we would have to restore a notion of precedence, where the extra arguments given to the `evalModules` function are taking precedence over the argument defined in `_module.args`.

I am not sure if we want to fix it if nobody has a concrete use-case.
