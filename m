From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snd_pcm_oss module not found
Date: Wed, 16 Jan 2019 17:13:25 +0000
Message-ID: <54074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54074
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `snd_pcm_oss` module is not found, resulting in this error on boot:

```
$ journalctl -b -p err
[...] systemd-modules-load[532]: Failed to find module 'snd_pcm_oss'
```

I think this is because `sound.enableOSSEmulation` defaults to `True` but the corresponding kernel modules don't seem to be compiled anywhere. Or at least not anywhere I could find.


### Steps to reproduce
On nixos, set `sound.enableOSSEmulation` to True (the default), `nixos-rebuild switch`, reboot, then run `journalctl -b -p err`


## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - channels(alex): `"nixos-19.03pre166308.626233eee6e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54074
