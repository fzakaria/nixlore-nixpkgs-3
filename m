From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus returns Operation not supported when connecting (s)ftp with gvfs.enable = true
Date: Tue, 30 Apr 2019 03:08:17 +0000
Message-ID: <60449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60449
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nautilus would return an `Operation not supported`, even with `services.gnome3.gvfs.enable = true;` in the config.

Edit: unsure if related or not, but MTP does not work either.

![](https://cdn.discordapp.com/attachments/361916911682060289/572618660586192896/unknown.png)

### Steps to reproduce

1. Add `gnome3.nautilus` to environment.systemPackages`
2. Add `services.gnome3.gvfs.enable = true;`
3. Run `nautilus`
4. If one tries to connect to a `(s)ftp` bookmarks, the above image is returned
4.5. If one tries to connect via the `Connect to server` field in `Other Locations`, the Connect button is greyed

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172361.cf3e277dd0b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(diamond): `"nixpkgs-19.09pre177248.ed1b59a98e7"`
 - channels(root): `"nixos-19.03.172361.cf3e277dd0b, nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

A copy of my `configuration.nix` can be found here: https://gitlab.com/diamondburned/dotfiles/blob/master/Scripts/nix/configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60449
