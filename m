From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chmod cannot operate on dangling symlink
Date: Sun, 25 Nov 2018 13:28:14 +0000
Message-ID: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the [Creating a NixOS live CD](https://nixos.wiki/wiki/Creating_a_NixOS_live_CD) wiki page we recommend importing [<nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/channel.nix) to get an initial copy of the channels. However, since yesterday *(I only noticed it yesterday)* when this import is added, I have an error `"chmod: cannot operate on dangling symlink"` preventing me from building my derivation (It works without the import).

I think I've identified the line causing the error.
https://github.com/NixOS/nixpkgs/blob/6c74e752280330afcdfbf400dc98c551d77bae50/nixos/modules/installer/cd-dvd/channel.nix#L20

### Steps to reproduce

Follow the guide, and make sure you have added the import.
*I had managed to reproduce the issue on a VPS with the latest version of the channels.*

## Technical details
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0, nixpkgs-19.03pre159739.3ae0407d3c9"`
 - channels(arnaud): `"nixos-19.03pre159472.80738ed9dc0, nixpkgs-19.03pre159739.3ae0407d3c9"`
 - nixpkgs: `/home/arnaud/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51025
