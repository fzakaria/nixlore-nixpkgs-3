From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave Browser and Pulse Audio : No Sound
Date: Sun, 30 Jun 2019 23:39:43 +0000
Message-ID: <63966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63966
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This happens from time to time with various Pulse Audio stuff but it's particularly annoying for a browser :(
I usually just have to open up Firefox or Chrome if I want to do anything with sound.

As an added note I am experiencing the issue using `home-manager`, but I have the exact same problem when installing with `nix-env`, `nix-shell`, and through `configuration.nix`, so I don't think the issue is `home-manager` related (although it is certainly possible).

Pulse's `pavucontrol` does not detect Brave at all, but I do sometimes get audio through my headphones or speakers randomly (regardless of what is set as the default sink). I think it is probably falling back to Alsa or something as the audio controller.

### Steps to reproduce

```nix
# /etc/nixos/configuration.nix
{ config, pkgs, ... }:
{
    # Various config stuff ...

    hardware.pulseaudio.enable = true;
    
    # Various config stuff ...
}
```

```nix
# ~/.config/nixpkgs/home.nix
{ config, pkgs, ... }:
{
    # Various config stuff ...

    home.packages = with pkgs; [
        # Various packages ...

        brave       

        # Various packages ....
    ];
    
    # Various config stuff ...
}
```

## Technical details

```sh
λ nix-shell -p nix-info --run "nix-info -m"                                                                             
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(camus): `"home-manager, nextbookit, nixos-mio"`
 - channels(root): `"home-manager, nixos-19.09pre183392.83ba5afcc96, nixos-hardware, nixos-stable-18.09.2574.a7e559a5504"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63966
