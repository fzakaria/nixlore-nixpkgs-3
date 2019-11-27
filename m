From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 15:54:32 +0000
Message-ID: <71300.c559145726@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559145726
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `TERMINFO_DIRS` is fine:

```
$ sudo nixos-container create 71300 --config '
  environment.systemPackages = with pkgs; [ alacritty neovim ];
'
host IP is 10.233.1.1, container IP is 10.233.1.2

$ sudo nixos-container start 71300

$ sudo nixos-container root-login 71300

[root@71300:~]# echo $TERMINFO_DIRS
/root/.nix-profile/share/terminfo:/etc/profiles/per-user/root/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
```
So, `/run/current-system/sw/share/terminfo` is in `TERMINFO_DIRS`. And `alacritty` files are there:
```
[root@71300:~]# find /run/current-system/sw/share/terminfo/ -name '*alacritty*'
/run/current-system/sw/share/terminfo/a/alacritty+common
/run/current-system/sw/share/terminfo/a/alacritty
/run/current-system/sw/share/terminfo/a/alacritty-direct
```
