From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa broken for speaker-test, aplay and mpv, but not for vlc and jack.
Date: Fri, 01 Feb 2019 01:18:06 +0000
Message-ID: <55025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55025
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When playing audio on alsa, I get the following errors:

* speaker-test: ``Setting of hwparams failed: Invalid argument``
* aplay file.wav: ``aplay: set_params:1403: Unable to install hw params:``
* mpv file.wav: ``[ao/alsa] Unable to set hw-parameters: Invalid argument``

Playing audio trough vlc or jack, both using alsa, works fine. 
Oddly, ``speaker-test -c 2`` gives sound as well.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.5, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.03pre167858.f2a1a4e93be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55025
