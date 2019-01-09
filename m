From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11 doesn't build on unstable
Date: Wed, 09 Jan 2019 20:37:24 +0000
Message-ID: <53708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53708
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm on unstable and `nixos-rebuild` fails because it can't build the following derivation:

```
/nix/store/8220ck2qcp4yvjzvfl38qacdfn9jhza7-nvidia-x11-410.78-4.20.drv
```

### Steps to reproduce

This was tested with a system featuring an Nvidia GPU and having a `configuration.nix` that uses X11.

* For root, set up the channel `nixos https://nixos.org/channels/nixos-unstable`
* `sudo nix-channel --update`
* `sudo nixos-rebuild build`

## Technical details

Running

```
nix-build /nix/store/8220ck2qcp4yvjzvfl38qacdfn9jhza7-nvidia-x11-410.78-4.20.drv > build.log 2>&1 
```

yields [this](https://gist.github.com/haslersn/fedc94f85c58d4c5314befa95705a6b8).

### `nix-shell -p nix-info --run "nix-info -m"`

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.9, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(haslersn): `""`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637, nixos-stable-18.09.1853.c2950341d03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53708
