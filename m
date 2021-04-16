From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Fri, 16 Apr 2021 14:41:30 +0000
Message-ID: <80933.c821226075@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-821226075
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/issues/108054#issuecomment-821191737

> Here is a workaround for those that are interested:
> 
> ```nix
> { config, lib, pkgs, ... }: {
> 
>   systemd.packages = [
>     (pkgs.runCommandNoCC "machines" {
>       preferLocalBuild = true;
>       allowSubstitutes = false;
>     } ''
>       mkdir -p $out/etc/systemd/system/
>       ln -s /etc/systemd/system/systemd-nspawn@.service $out/etc/systemd/system/systemd-nspawn@archlinux.service
>     '')
>   ];
> 
>   systemd.services."systemd-nspawn@archlinux".wantedBy = [ "machines.target" ];
> 
> }
> ```
