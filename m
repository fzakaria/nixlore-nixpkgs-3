From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard service: allow empty interfaces
Date: Sat, 25 May 2019 11:24:34 +0000
Message-ID: <61743.c495910076@nixpkgs.nixlore.dev>
In-Reply-To: <61743@nixpkgs.nixlore.dev>
References: <61743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61743#issuecomment-495910076
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uff, yet another NixOS module to setup wireguard - we now have `networking.wireguard`, `networking.wg-quick`, and `systemd.network.netdevs.<name>` (with `netdevConfig.Kind = "wireguard"`) :smile:

With the plans to switch more of the `networking.*` module to `systemd-networkd`, I still think this PR makes sense - I consider `wg-quick` a specific way of setting up wireguard.

Can we unify the kernel and userland part from `nixos/modules/services/networking/wg-quick.nix`
```
    boot.extraModulePackages = [ kernel.wireguard ];
    environment.systemPackages = [ pkgs.wireguard-tools ];
```
with the one already present in `nixos/modules/services/networking/wireguard.nix`?

`nixos/modules/services/networking/wg-quick.nix` should simply set `networking.wireguard.enable = true;` inside the `config = mkIf (cfg.interfaces != {})`, together with setting up the wg-quick specific units.
