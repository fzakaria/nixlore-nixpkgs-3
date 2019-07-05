From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: Add libpulseaudio
Date: Fri, 05 Jul 2019 10:25:37 +0000
Message-ID: <64331.c508712604@nixpkgs.nixlore.dev>
In-Reply-To: <64331@nixpkgs.nixlore.dev>
References: <64331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64331#issuecomment-508712604
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!
Tested locally on `NixOS`.
I can hear the sound when I watch `YouTube` videos.

My ` /etc/nixos/configuration.nix`:
```
# /etc/nixos/configuration.nix
{ config, pkgs, ... }:
{
    # Various config stuff ...

    hardware.pulseaudio = {
        enable = true;
        daemon.config = {
              flat-volumes = "no";
        };
        package = pkgs.pulseaudioFull;
        extraModules = [ pkgs.pulseaudio-modules-bt ];
    };

    # Various config stuff ...
}
```
