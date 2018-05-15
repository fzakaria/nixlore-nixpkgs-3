From: "Semantimancer" <Semantimancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuration not kept after reboot
Date: Tue, 15 May 2018 01:12:56 +0000
Message-ID: <40533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40533
X-GitHub-Login: Semantimancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I added google-play-music-desktop-player to my configuration.nix, ran nixos-rebuild switch, and was able to use the program as normal. When I shut the computer down and reboot, however, I am unable to call it up until I run nixos-rebuild switch again.

[My configuration.nix](https://github.com/Semantimancer/dotfiles/blob/master/Irmo_configuration.nix)

[Original post post on the issue (reddit)](https://www.reddit.com/r/NixOS/comments/8jfuuw/configuration_not_taking/)

### Steps to reproduce

Add google-play-music-desktop-player to configuration.nix
`nixos-rebuild switch`
`google-play-music-desktop-player` (it works)
`reboot`
`google-play-music-desktop-player` ("command not found" error)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.37, NixOS, 18.03.132192.ce0d9d638de (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40533
