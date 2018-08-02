From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should nixos-rebuild switch --upgrade update all channels?
Date: Thu, 02 Aug 2018 14:48:58 +0000
Message-ID: <44360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44360
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I expected it would update all channels and struggled with problems due to other channels are not updated.

The docs are clear that it only updates the nixos channel. https://nixos.org/nixos/manual/#sec-upgrading

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-rebuild.sh#L197

I had to use `nix-channel --update` in addition to rebuild the system.

So i suggest to change this to actually update all channels.

In 2015, this change was already proposed by @aszlig, but @edolstra had concerns that users might not want to update all channels. What do you think now? https://github.com/NixOS/nixpkgs/pull/7349#discussion_r28225135

Maybe in that case such users can use `nix-channel --update nixos; nixos-rebuild switch` and a user that just want to update everything runs `nixos-rebuild switch --upgrade`?

### Steps to reproduce

1. have packages from unstable https://github.com/davidak/nixos-config/commit/a1241ef3abe6469455991a75781ca2096ac21928
2. `nixos-rebuild switch --upgrade`
3. wonder why packages from unstable are not updated

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.03.133017.0e55dde2eaa (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133023.18401b99f3f, nixos-hardware, nixos-unstable-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44360
