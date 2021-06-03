From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is not overriding/specializing a systemd template unit file
Date: Thu, 03 Jun 2021 16:18:53 +0000
Message-ID: <80933.c853999965@nixpkgs.nixlore.dev>
In-Reply-To: <80933@nixpkgs.nixlore.dev>
References: <80933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-853999965
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From [#108054 (comment)](https://github.com/NixOS/nixpkgs/issues/108054#issuecomment-821191737)
> 
> > Here is a workaround for those that are interested:
> > ```nix
> > { config, lib, pkgs, ... }: {
> > 
> >   systemd.packages = [
> >     (pkgs.runCommandNoCC "machines" {
> >       preferLocalBuild = true;
> >       allowSubstitutes = false;
> >     } ''
> >       mkdir -p $out/etc/systemd/system/machines.target.wants/
> >       ln -s /etc/systemd/system/systemd-nspawn@.service $out/etc/systemd/system/systemd-nspawn@archlinux.service
> >     '')
> >   ];
> > 
> >   systemd.services."systemd-nspawn@archlinux".wantedBy = [ "machines.target" ];
> > 
> > }
> > ```

For NixOS newbies like me, this should be put in `/etc/nixos/configuration.nix`, and only the `systemd.packages` part, not the `systemd.services` part.
