From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpulseaudio-8.0-dev is added to LD_LIBRARY_PATH of Firefox
Date: Sun, 01 May 2016 00:07:11 +0000
Message-ID: <15126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15126
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After setting `nixpkgs.config.pulseaudio = true`, Firefox should pick it up, as can be seen in https://github.com/NixOS/nixpkgs/blob/f6d7cefa7ba6429ec2a324ac3ae1fcefb45bdf0b/pkgs/applications/networking/browsers/firefox/wrapper.nix#L52.

However, `/nix/store/*-libpulseaudio-8.0-dev/lib` is added to the `LD_LIBRARY_PATH` in the wrapper script, instead of the compiled `/nix/store/*-libpulseaudio-8.0/lib`. Because of that, Firefox can’t see `libpulse*.so`’s and falls back to the ALSA sink.

Relevant change in my nixos-config is in https://github.com/michalrus/dotfiles/commit/875cbbe13d59bf2f82f3755967e40712dcdf7f83.
### Steps to reproduce

```
% cat $(which firefox) | grep pulse

export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/dmbwn5933n5q4pk3i4y9zb4vbxynf9aj-libpulseaudio-8.0-dev/lib
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/dmbwn5933n5q4pk3i4y9zb4vbxynf9aj-libpulseaudio-8.0-dev/lib64
```
## Technical details
- System: 16.09pre82105.7465bcd (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15126
