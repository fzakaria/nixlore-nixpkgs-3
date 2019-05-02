From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us segfaults at startup
Date: Thu, 02 May 2019 17:50:05 +0000
Message-ID: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`zoom-us` segfaults at startup, in NixOS. I'd like to undertstand how I could debug this further.

### Steps to reproduce
Add the `zoom-us` package in your `/etc/nixos/configuration.nix` and:

```
$ zoom-us                                           
zoom started.
[1]    16172 segmentation fault  zoom-us
```

## Technical details

Output of `nix-shell -p nix-info --run "nix-info -m"`:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.30, NixOS, 19.09pre177651.aeb464dfd37 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(carlo): `""`
 - channels(root): `"nixos-19.09pre177651.aeb464dfd37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60784
