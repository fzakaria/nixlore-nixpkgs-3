From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dotnet-stage0-sdk (`aarch64-linux`)
Date: Thu, 17 Dec 2026 17:01:11 +0000
Message-ID: <603842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603842
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

try building `dotnet-sdk` on the latest (at the time of writing) nixos-unstable commit: 23bf3288d87fd6d46b0f2ef6e7050b770839f5d6

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357777356

### Relevant log output

```console
dotnet-stage0-sdk> Running phase: patchPhase
dotnet-stage0-sdk> Running phase: updateAutotoolsGnuConfigScriptsPhase
dotnet-stage0-sdk> Running phase: configurePhase
dotnet-stage0-sdk> no configure script, doing nothing
dotnet-stage0-sdk> Running phase: buildPhase
dotnet-stage0-sdk> no Makefile or custom buildPhase, doing nothing
dotnet-stage0-sdk> Running phase: installPhase
dotnet-stage0-sdk> cp: cannot stat '/nix/store/qc21xrqdcn0jxxgj87g0czl2595mfh6h-dotnet-stage0-vmr-11.0.0/lib/dotnet-sdk-11.0.100-linux-arm64': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261215.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-linux
Additional system types: x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/poz/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/poz/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/poz/.nix-profile/etc/xdg/nix/nix.conf:/home/poz/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/poz/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/poz/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7s3lachfc17a35yhfl5hvir6pvflcqay-lix-2.95.4/share`
 - nixpkgs: `/nix/store/2ygbzarm1lqnhww8zb8cgn19yy0287kd-source`

### Notify maintainers

@corngood 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603842
