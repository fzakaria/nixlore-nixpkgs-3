From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: puredata sound via alsa is broken
Date: Thu, 07 Dec 2017 11:04:58 +0000
Message-ID: <32407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32407
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When you try to use ``ALSA`` as the sound engine in pd, there is no sound.
The ``jack`` engine works fine.

### Steps to reproduce
- run puredata
- click
  - ``Media -> ALSA``
  - ``Media -> DSP on``
  - ``Media -> Test Audio and MIDI``
- in the new window, click ``60`` under ``test tones``

There should be a test tone playing now, but there isn't.

## Technical details

The first window outputs:
```audio I/O stuck... closing audio.```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121925.3eccd0b11d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32407
