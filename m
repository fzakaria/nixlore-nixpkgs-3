From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: update-resolve-conf.sh not found
Date: Thu, 21 Nov 2019 09:20:25 +0000
Message-ID: <73822.c556993609@nixpkgs.nixlore.dev>
In-Reply-To: <73822@nixpkgs.nixlore.dev>
References: <73822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73822#issuecomment-556993609
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this would be such a great idea. Nix/OS already does quite a few things differently from other distributions, so this is not unique. Usually it would be a module's responsibility to set links in `/etc` and not the package's.

For instance, on my system, I don't even have an `/etc/openvpn` directory and the config is loaded from the nix store.

Especially in the case of configuration files, which are meant to be adjusted to the environment, I don't see a strong case linking to this script from /etc just because it's a convention. Not sure I understand the part about several services providing many configuration files - could you explain?

If the issue is to reliably find the location of the script, one can use sth like;
```
> nix-instantiate --eval '<nixpkgs>' -A pkgs.update-resolv-conf.outPath                                                                   
"/nix/store/j2rz5ibq4idfgg015xwrkdjqc9kxc8z5-update-resolv-conf-2017-06-21"
```
If one were to use a module (like the openvpn module) to generate the config, it's quite straight-forward to point to the location doing sth like;
```
services.openvpn.servers.myvpn.config = ''
  [...]
  up ${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf
  [...]
'';
```
cc @abbradar as the maintainer
