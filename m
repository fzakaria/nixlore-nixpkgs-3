From: "LoricAndre" <LoricAndre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/display-managers/ly: module fails to evaluat due to missing `finalConfig.tty`
Date: Mon, 14 Dec 2026 10:44:26 +0000
Message-ID: <602271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602271
X-GitHub-Login: LoricAndre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When trying to build my NixOS configuration including `ly`, I get this error:

```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'tty' missing
       at /nix/store/ki5ajrg4jjawqrnrvv6mzfy7pwqbymgb-source/nixos/modules/services/display-managers/ly.nix:231:53:
          230|           StandardInput = "tty";
          231|           TTYPath = "/dev/tty${toString finalConfig.tty}";
             |                                                     ^
          232|           TTYReset = "yes";

       note: trace involved the following derivations:
       derivation 'nixos-system-rog-27.05.20261211.5845f98'
```

### Steps to reproduce

1. Add `services.displayManager.ly.enable = true;` to your nixos configuration
2. Build the configuration

### Expected behaviour

It should build and work, it doesn't

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67-cachyos-lto, NixOS, 27.05 (Axolotl), 27.05.20261208.9215894`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/loric/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/loric/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/loric/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/loric/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/loric/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v3ysdlrmyhfzn09km4j2fqk15mvz1dcz-lix-2.95.4/share`
 - nixpkgs: `/nix/store/rsyacikvyxsz6a1m3z6v8kn3h04c7di8-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602271
