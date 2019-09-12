From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Thu, 12 Sep 2019 21:10:52 +0000
Message-ID: <62832.c531008247@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-531008247
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one possibility might be to introduce a /etc/nixos/default.nix:
>
> ```nix
> let
>   nixpkgs = <nixpkgs>; # pin nixpkgs here if you want
>   pkgs = import nixpkgs {
>     config = {}; # potentially override the system config here
>     overlays = []; # <- set your overlays here
>   };
> in
>   pkgs.mkNixOS (import ./configuration.nix)
> ```
>
> The overlays are not configurable from nixos modules anymore but that might be a bad idea anyways.

This example is not hypothetical, since `mkNixOS` already exists in the form of `(import <nixpkgs/nixos> {}).system`. In practice it could look like this:

`$PREFIX/nixos/default.nix`:
```nix
let
  nixos = <nixpkgs/nixos>; # pin NixOS here if you want
  configuration = /path/to/config.nix; # no need for `NIXOS_CONFIG`
in
import nixos { inherit configuration; }
```
Then call `nixos-rebuild -I nixpkgs=$PREFIX` to build the system using [configuration modules](https://github.com/NixOS/nixpkgs/blob/428a8fe772143d70e1e03cb9a433b6e4bf7e3fce/nixos/modules/installer/tools/nixos-rebuild.sh#L352-L362) and [`nixos-rebuild`](https://github.com/NixOS/nixpkgs/blob/428a8fe772143d70e1e03cb9a433b6e4bf7e3fce/nixos/modules/installer/tools/nixos-rebuild.sh#L221-L228) from the pinned version.

Note though that it will break the [fallback cases](https://github.com/NixOS/nixpkgs/blob/f523177869ee85b60ffb08400cc2c7d8fb7e1f2e/nixos/modules/installer/tools/nixos-rebuild.sh#L296-L316) when `nix` cannot build a newer version of itself.

For convenience I would add a wrapper to `environment.systemPackages`:
```nix
{ config, pkgs, ...}:
let
  nixos-rebuild = pkgs.writeScriptBin "nixos-rebuild" ''
    #!${pkgs.stdenv.shell}
    exec ${config.system.build.nixos-rebuild}/bin/nixos-rebuild -I $PREFIX $@
  '';
in
{
  config.environment.systemPackages = [ nixos-rebuild ];
}
```
When using `autoUpgrade` you have to add `autoUpgrade.flags = [ "-I" "$PREFIX" ];`. Yes, auto-upgrading makes sense even in this setting, for example if you want to impurely track the `unstable` branch.

I would like to stress for clarification that we really want to pin a `nixos` version, which in turn specifies the `nixpkgs` version the configuration modules depend on.

While the OS distribution and the package collection are two distinct things, right now they live in the same repository ["for consistency"](https://github.com/NixOS/nixpkgs/blob/428a8fe772143d70e1e03cb9a433b6e4bf7e3fce/nixos/modules/misc/nixpkgs.nix#L89-L93) (whatever that means). So the way of specifying the dependency is a bit obfuscated, and although that is not essential, it was misleading me when working this out. In hindsight, the [warning](https://github.com/NixOS/nixpkgs/blob/428a8fe772143d70e1e03cb9a433b6e4bf7e3fce/nixos/modules/misc/nixpkgs.nix#L105-L106) on `nixpkgs.pkgs` totally makes sense. Overriding that option is what we usually *do not want*.
