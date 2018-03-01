From: "ljani" <ljani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper-V triggered shutdown does not work
Date: Thu, 01 Mar 2018 06:29:56 +0000
Message-ID: <35902.c369488019@nixpkgs.nixlore.dev>
In-Reply-To: <35902@nixpkgs.nixlore.dev>
References: <35902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35902#issuecomment-369488019
X-GitHub-Login: ljani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I was on 4.9, but I tested `kernelPackages = pkgs.linuxPackages_latest;` just now and it seems to work fine as well.

```
[jani@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3099.ebe462bdc94 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jani): `""`
 - channels(root): `"nixos-17.09.3099.ebe462bdc94"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

EDIT: It seems a bit confusing. My conclusion is that this has something to do with `systemd`, because 4.15 kernel was fine on 17.09, but not on 18.03?
