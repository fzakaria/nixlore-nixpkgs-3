From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: logseq_og
Date: Sat, 26 Dec 2026 23:42:36 +0000
Message-ID: <607814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607814
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226234236.GMAd15IkIirq3HrJxdW8Q_n9Qd53mtsvzNezSmgnw4Y@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Package fails at the install stage

### Steps to reproduce

Just build the package on current nixos unstable, or on master

### Minimal reproducer

```nix
`nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/d733cfb8a3e9450ba57d66f90838f9f5b2d7c527.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.logseq'`
```

### Expected behaviour

The package builds and runs just fine

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261113.d5cc683`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-1d33798
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/toast/.config/nix/nix.conf:/nix/store/6g426l79z8iss69ajdr3f16dlh33bs9y-plasma-workspace-6.8.3/etc/xdg/nix/nix.conf:/nix/store/881z2flnpj5zy2hfvfsrscahzpm5si5w-baloo-6.31.0/etc/xdg/nix/nix.conf:/home/toast/.config/kdedefaults/nix/nix.conf:/home/toast/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/toast/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/toast/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/toast/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/toast/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/27sslpzxb7vhjqpzjyf2w77ykxgy3f3a-lix-2.97.0-dev-1d33798/share`
 - nixpkgs: `/nix/store/zakqk45ps6q9s4fjnjqkvp8hdnhkgd5f-source`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607814
