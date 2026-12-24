From: "steelman" <steelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zigbee2mqtt: is it necessary to include biome
Date: Thu, 24 Dec 2026 15:30:48 +0000
Message-ID: <606954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606954
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224153048.lhTHEO788scHs7kG2lwSpJ7ireKWfreXgRYpN__UCl4@z>

### Nixpkgs version

- Previous Stable (26.05)

### Describe the bug

Upgrading zigbee2mqtt from 2.14.2 to 2.14.4 takes up additional 32 MiB of space.

```
nix store diff-closures /nix/store/p7jsgi083l49b2x77643lqjf3a84m1p5-zigbee2mqtt-2.14.2 /nix/store/mcn388k2ybsb9r22m9q66b6mrlwabkan-zigbee2mqtt-2.14.4/
nodejs: 24.22.1 → 24.22.3
nodejs-slim: 24.22.1 → 24.22.3, +11.1 KiB
zigbee2mqtt: 2.14.2 → 2.14.4, +33405.3 KiB
```

Apparently nearly all of it is because of biome

```
ll -h /nix/store/mcn388k2ybsb9r22m9q66b6mrlwabkan-zigbee2mqtt-2.14.4/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/@biomejs+cli-linux-x64@2.6.9/node_modules/@biomejs/cli-linux-x64/biome   /nix/store/p7jsgi083l49b2x77643lqjf3a84m1p5-zigbee2mqtt-2.14.2/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/@biomejs+cli-linux-x64@2.5.11/node_modules/@biomejs/cli-linux-x64/biome 
-r-xr-xr-x 1 root root 96M sty  1  1970 /nix/store/mcn388k2ybsb9r22m9q66b6mrlwabkan-zigbee2mqtt-2.14.4/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/@biomejs+cli-linux-x64@2.6.9/node_modules/@biomejs/cli-linux-x64/biome
-r-xr-xr-x 1 root root 66M sty  1  1970 /nix/store/p7jsgi083l49b2x77643lqjf3a84m1p5-zigbee2mqtt-2.14.2/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/@biomejs+cli-linux-x64@2.5.11/node_modules/@biomejs/cli-linux-x64/biome
```

### Steps to reproduce

Get zigbee2mqtt-2.14.4.

### Minimal reproducer

```nix
nix-build -E 'let nixpkgs = builtins.fetchTarball "https://releases.nixos.org/nixos/26.05/nixos-26.05.16219.d2459b10f99a/nixexprs.tar.zst"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.zigbee2mqtt'
```

### Expected behaviour

Biome is not included in zigbee2mqtt. (Is it necessary during runtime?)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.16219.d2459b10f99a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/steelman/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/steelman/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/steelman/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/steelman/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6n4axnhcm8wdc3y2wxarz3i17lba530r-lix-2.94.3/share`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606954
