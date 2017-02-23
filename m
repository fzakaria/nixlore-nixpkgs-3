From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Thu, 23 Feb 2017 20:13:41 +0000
Message-ID: <22948.c282107400@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-282107400
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce (`17.03pre101636.183eeb3 (Gorilla)`):

```
 0 │ sudo nixos-container create foo
[sudo] Passwort für m: 
host IP is 10.233.1.1, container IP is 10.233.1.2
these derivations will be built:
  /nix/store/2id8ndm2454297vi4g15nqgbzqvn3gd2-system-path.drv
  /nix/store/48j19yxivrkvgrgl0a28d14mmn5f3kg2-dbus-1.drv
  /nix/store/m98654zdy53739dcvn9ic13yszb1l072-unit-polkit.service.drv
  /nix/store/w5rbjwbv473bvwli7igjaa9l4pycah35-unit-dbus.service.drv
  /nix/store/b5cir4s84dkp3mjcsgv3qxkf0kkbbbxh-system-units.drv
  /nix/store/plrc7pnrwyf4aygh3xhjvfh8mv270hjb-user-units.drv
  /nix/store/vlqzkl24xg4sdc2b2cq12x61szynnv3k-etc-hostname.drv
  /nix/store/7sgcd4bsj78mhpid23rwcqzh41l32kv1-etc.drv
  /nix/store/b5s6943hlbi3gq87jvachf92jmz3555b-users-groups.json.drv
  /nix/store/q7b8iralxi12jc91pq1mb5dq4qndjv35-nixos-system-foo-17.03pre101636.183eeb3.drv
building path(s) ‘/nix/store/8pwypxrpvq5pmgwynfzmrbw80h1mgypj-users-groups.json’
building path(s) ‘/nix/store/89nvwqbdy2ql0qagwrd6353c3zh24gbr-etc-hostname’
building path(s) ‘/nix/store/vkb974w01q2fc8wvd79lrn5as6lkmrng-system-path’
created 4113 symlinks in user environment
install-info: warning: no info dir entry in `/nix/store/vkb974w01q2fc8wvd79lrn5as6lkmrng-system-path/share/info/time.info'
building path(s) ‘/nix/store/vpsg13xa75b6ysm6nvb95snnizmjmnpy-dbus-1’
building path(s) ‘/nix/store/4nnca1j56bi7rwcn5vkcd6n99sa5ikzg-unit-polkit.service’
building path(s) ‘/nix/store/9lsd7pwys3q8xw6fgyi9zni7009kg04w-unit-dbus.service’
building path(s) ‘/nix/store/zp0js20av3c6cq6jb47gcnbns5zmbidj-system-units’
building path(s) ‘/nix/store/2b9gjh3jgrnsp0x7x4ngzy89655pw0hw-user-units’
building path(s) ‘/nix/store/x13llsl0vca2mq879rbpljjdr7394gz5-etc’
building path(s) ‘/nix/store/nfn3szjfjrv1zfmlrd16qli7ajncnc79-nixos-system-foo-17.03pre101636.183eeb3’
 0 │ sudo nixos-container start foo
 0 │ sudo nixos-container status foo
up
```
