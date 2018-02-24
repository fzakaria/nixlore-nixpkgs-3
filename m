From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Sat, 24 Feb 2018 01:07:04 +0000
Message-ID: <35415.c368182858@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368182858
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how much time I'll have this weekend, it's pretty easy to reproduce if anybody else wants to take a shot at it. Tmux will die when the ssh connection closes.

```nix
{ config, lib, pkgs, ... }:
{
  services.mingetty.autologinUser = "root";
  virtualisation.graphics = false;

  users.users.foo = {
    uid = 1000;
    group = "foo";
    isNormalUser = true;
    openssh.authorizedKeys.keys = [ "..." ];
  };
  users.groups.foo = { gid = 1000; };

  environment.systemPackages = [ pkgs.tmux ];
  services.openssh.enable = true;
}
```

```sh
export QEMU_NET_OPTS="hostfwd=tcp::3000-:22"
nixos-rebuild build-vm -I nixos-config=foo.nix -I nixpkgs=.
./result/bin/run-nixos-vm

ssh -i ./foo_rsa -p 3000 foo@127.0.0.1
```
