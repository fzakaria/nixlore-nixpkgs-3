From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd: doesn't send audio to localhost on tcp
Date: Thu, 15 Mar 2018 18:09:13 +0000
Message-ID: <37131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37131
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As per the [arch wiki](https://wiki.archlinux.org/index.php/Music_Player_Daemon/Tips_and_tricks#Local_.28with_separate_mpd_user.29).

> Mar 15 13:03:20 okinan mpd[4517]: exception: "Local Music Player Daemon" [pulse] failed to play: suspended
> Mar 15 13:03:20 okinan mpd[4517]: exception: "Local Music Player Daemon" [pulse] failed to play: suspended
> Mar 15 13:03:20 okinan mpd[4517]: exception: "Local Music Player Daemon" [pulse] failed to play: suspended
> Mar 15 13:03:20 okinan mpd[4517]: exception: Failed to open audio output

Related configuration:
`hardware.pulseaudio.extraConfig = "load-module module-native-protocol-tcp auth-ip-acl=127.0.0.1";`

`services.mpd = {`
`  ...`
`  extraConfig = ''`
`    ...`
`    audio_output {`
`      type    "pulse"`
`      name    "Local Music Player Daemon"`
`      server  "127.0.0.1"`
`    }`
`  '';`
`};`

### Steps to reproduce
Install and enable mpd audio output to 127.0.0.1 for pulseaudio.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37131
