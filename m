From: "elaOnMars" <elaOnMars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Radeon graphics ring stalled issue
Date: Thu, 26 Apr 2018 21:10:13 +0000
Message-ID: <39573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39573
X-GitHub-Login: elaOnMars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A nearly new NixOS system produces Radeon graphics
ring 0 stalls in tty1. I have only installed only a few packages
and adjusted the default configuration.nix slightly.

Maybe a missing driver?

<snip>
...
[72636.650438] radeon 0000:01:00.0: ring 0 stalled for more than 15551020msec                                                                                   [73618.503749] radeon 0000:01:00.0: ring 0 stalled for more than 16532828msec                                                                                   [73619.007766] radeon 0000:01:00.0: ring 0 stalled for more than 16533332msec                                                                                   [73619.511789] radeon 0000:01:00.0: ring 0 stalled for more than 16533836msec                                                                                   [73620.015807] radeon 0000:01:00.0: ring 0 stalled for more than 16534340msec                                                                                   [73620.519850] radeon 0000:01:00.0: ring 0 stalled for more than 16534844msec
...
</snip>

UPDATE: This happens also on Archlinux as I have observed yesterday.

### Steps to reproduce
I don't know how to trigger those errors.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`

## Related issues?
https://github.com/NixOS/nixpkgs/issues/30188 (closed)
https://github.com/NixOS/nixpkgs/issues/31154 (closed)
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39573
