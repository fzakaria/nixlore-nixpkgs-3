From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: geos
Date: Sat, 26 Dec 2026 19:24:45 +0000
Message-ID: <607735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607735
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226192445.Qk8ltkqpjW0kFLuOzl09xIfeS_8AFwfT6RX8u4XR_TQ@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build .#geos` or `nix-build -A geos` on Darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358205909/step/1/log

### Relevant log output
```console
190/508 Test #189: unit-geom-CurvePolygon .....................................   Passed    0.07 sec
        Start 192: unit-geom-Geometry-clone
191/508 Test #191: unit-geom-Envelope .........................................***Failed    0.07 sec
===============================
  GEOS Unit Test Suite
===============================

geos::geom::Envelope: .....[6=F]..............

---> group: geos::geom::Envelope, test: test<6>
     problem: assertion failed
     failed assertion: `FE_INVALID raised`

tests summary: failures:1 ok:19

        Start 193: unit-geom-Geometry-covers
192/508 Test #192: unit-geom-Geometry-clone ...................................   Passed    0.07 sec
        Start 194: unit-geom-Geometry-difference
```
### Additional context

Seems to only occur on Darwin

### System metadata

fetching path input 'path:/nix/store/a1mvk9wkgxxx55clbfwjjavdwq8h1yw9-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qyxaxq3il8bqzx23rfhimwm5jvgjqrg1-lix-2.95.4/share`
 - nixpkgs: `/nix/store/a1mvk9wkgxxx55clbfwjjavdwq8h1yw9-source`

### Notify maintainers

https://github.com/NixOS/nixpkgs/blob/7a5c596bfd77fd692739bfb3d4df8400d28f7fdd/pkgs/by-name/ge/geos/package.nix#L40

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607735
