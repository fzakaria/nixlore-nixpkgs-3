From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails
Date: Wed, 27 Jan 2016 12:03:33 +0000
Message-ID: <12629.c175586772@nixpkgs.nixlore.dev>
In-Reply-To: <12629@nixpkgs.nixlore.dev>
References: <12629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12629#issuecomment-175586772
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what does
>  system.stateVersion
> in configuration.nix equal?

It is not set in configuration.nix:

```
{ config, pkgs, ...}:
{
  imports = [
    ./amazon-base-config.nix
  ];
  ec2.hvm = true;
}
```

`/etc/nixos/amazon-base-config.nix` contains:

```
{ modulesPath, ...}:
{
  imports = [ "${modulesPath}/virtualisation/amazon-config.nix" ];
  services.journald.rateLimitBurst = 0;
}
```

When I remove the import of disappeared amazon-config.nix, I have the following output:

```
[root@nixos-master:~]# nixos-rebuild switch
building Nix...
error: evaluation aborted with the following error message: вЂThis version of Nixpkgs requires Nix >= 1.10, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_NixpkgsвЂ™
(use вЂ--show-traceвЂ™ to show detailed location information)
error: evaluation aborted with the following error message: вЂThis version of Nixpkgs requires Nix >= 1.10, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_NixpkgsвЂ™
(use вЂ--show-traceвЂ™ to show detailed location information)
error: evaluation aborted with the following error message: вЂThis version of Nixpkgs requires Nix >= 1.10, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_NixpkgsвЂ™
/nix/store/pv978avci7km39zb4hi1p9gin3ys03r4-nixos-16.03pre75763.bf605c1/nixos/nixpkgs/nixos/modules/installer/tools/nixos-rebuild.sh: line 259: return: /nix/store/xryr9g56h8yjddp89d6dw12anyb4ch7c-nix-1.10: numeric argument required
```

My $NIX_PATH is `/nix/var/nix/profiles/per-user/root/channels/nixos:nixpkgs=/etc/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels`
and channels are 

```
[root@nixos-master:~]# nix-channel --list
nixos https://nixos.org/channels/nixos-unstable-small
```

I've used `nix-collect-garbage -d` often before that and several times hit https://github.com/NixOS/nix/issues/575
