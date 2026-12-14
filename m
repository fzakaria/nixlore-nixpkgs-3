From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intune-portal: latest version bump missing libfido2 dependency
Date: Mon, 14 Dec 2026 15:24:37 +0000
Message-ID: <602363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602363
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Since the update to `1.2610.8-resolute` (4f5a2ab2d6c51), `intune-portal` fails to start:

    $ intune-portal
    intune-portal: error while loading shared libraries: libfido2.so.1: cannot open shared object file: No such file or directory

The new upstream binary links against `libfido2.so.1`. The version bump only changed `version` and `hash`, so `libfido2` is not in the rpath set via `patchelf --set-rpath` in `buildPhase`.

    $ ldd $(readlink -f $(which intune-portal)) | grep 'not found'
        libfido2.so.1 => not found



### Steps to reproduce

1. Enable `services.intune.enable = true;` on a nixpkgs revision that includes 4f5a2ab2d6c51 (seen on b1b875982b17dabde9b4a37f3e229e74913e6db3).
2. Run `intune-portal`.

### Minimal reproducer

```nix

```

### Expected behaviour

Intune Portal starts.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261206.55d7392`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/w0rm/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/w0rm/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/w0rm/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/w0rm/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/w0rm/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h705jky1ajy068vnv71wp7dnc30dgkxz-lix-2.95.4/share`
 - channels(root): `""`
 - nixpkgs: `/home/w0rm/.nix-defexpr/50-home-manager/nixpkgs`

### Notify maintainers

@rhysmdnz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/602363
