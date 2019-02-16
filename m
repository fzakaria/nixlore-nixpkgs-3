From: "TheoMcGinley" <TheoMcGinley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sharp audio spikes after nix-channel update to 18.09
Date: Sat, 16 Feb 2019 17:52:23 +0000
Message-ID: <55914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55914
X-GitHub-Login: TheoMcGinley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This happens most commonly when I am playing music via mpd and I get a notication sound of any sort (could be from steam, a tab in a browser, etc) - the volume suddenly increases substantially, making both the music much louder than it should be.


### Steps to reproduce
1) ensure mpd is in environment.systemPackages in /etc/nixos/configuration.nix and is active
2) play music using mpd
3) have sound from another program play (easiest to spot with notifcations)

The volume spikes and creates a harsh sound before immediately dipping back to regular levels.


## Technical details

`nix-shell -p nix-info --run "nix-info -m"` results: 

these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev
copying path '/nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09.1985.749a3a0d00b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1985.749a3a0d00b, nixos-unstable-small-19.03pre167359.ba9d958adfc"`
 - channels(theo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

pulseaudio config: 
hardware.pulseaudio.enable = true;
hardware.pulseaudio.package = pkgs.pulseaudioFull;
hardware.pulseaudio.support32Bit = true;
hardware.pulseaudio.daemon.config = { default-sample-rate = 48000; };

note that I am using headphones plugged into a focusrite scarlett 2i4 audio interface connected to the computer.

Any help is appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55914
