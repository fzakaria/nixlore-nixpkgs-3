From: "hurricanehrndz" <hurricanehrndz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Tue, 29 Nov 2022 12:27:00 +0000
Message-ID: <38161.c1330553392@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-1330553392
X-GitHub-Login: hurricanehrndz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another take on it
> > ```nix
> > { pkgs, config, lib, ... }:
> > let
> >   nur-no-pkgs = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {};
> > in {
> > 
> >   imports = [
> >     nur-no-pkgs.repos.dukzcry.modules.cockpit
> >   ];
> > 
> >   services.cockpit = {
> >     enable = true;
> >     port = 9090;
> >   };
> > 
> > }
> > ```
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > `sudo systemctl start cockpit.socket`
> > Tested features:
> >
> > * Logs
> > * Virtual Machines (cockpit-machines module)
> > * Services
> > * Terminal
> >
> > Code: https://github.com/repos-holder/nur-packages/blob/master/pkgs/cockpit/default.nix https://github.com/repos-holder/nur-packages/blob/master/pkgs/cockpit/machines.nix https://github.com/repos-holder/nur-packages/blob/master/pkgs/libvirt-dbus.nix https://github.com/repos-holder/nur-packages/blob/master/modules/cockpit.nix
>
> Tried to create a virtual machine, no luck, OS list is empty. Cannot create VM without choosing the operating system. I tried to fix it but I got the following error:
>
> ```
> Traceback (most recent call last):
>   File "<string>", line 7, in <module>
>   File "/nix/store/x9646yl53vv1jwhjrlrjb4fv7fssgm3n-python3-3.9.6-env/lib/python3.9/site-packages/gi/__init__.py", line 126, in require_version
>     raise ValueError('Namespace %s not available' % namespace)
> ValueError: Namespace Libosinfo not available
> ```
>
> ![image](https://user-images.githubusercontent.com/17197542/163812470-159cb989-4eb0-4e81-b126-362458af1738.png)

You require libosinfo, and osinfo-db
