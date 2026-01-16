From: "WhiteHusky" <WhiteHusky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wivrn: allow specifying a config file for wivrn
Date: Fri, 16 Jan 2026 16:43:24 +0000
Message-ID: <480752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480752
X-GitHub-Login: WhiteHusky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260116164324.Gwk7MAWAMhZ5BMepcC4mZggwE8WPK9Hm5IugZIoYrts@z>

Based off how [nixos/modules/services/networking/bind.nix](https://github.com/NixOS/nixpkgs/blob/1412caf7bf9e660f2f962917c14b1ea1c3bc695e/nixos/modules/services/networking/bind.nix) handles configuration

---

For a bit more context, this was born out of [WiVRn/WiVRn#1de1b19](https://github.com/WiVRn/WiVRn/commit/1de1b1920100045c62890e2a179b851e696e0e4b) breaking nix-community/nixpkgs-xr (nix-community/nixpkgs-xr#613) and there not being a good escape hatch out of the situation since I prefer to declare my WiVRn configuration.

For those who get caught in the situation (and this PR does get merged) and would like a copy-paste,
```nix
systemd.user.services.wivrn.serviceConfig.ExecStart = lib.mkForce
  "${pkgs.wivrn} -f ${config.services.wivrn.config.file}";
```
or if `highPriority`
```nix
systemd.user.services.wivrn.serviceConfig.ExecStart = lib.mkForce
  "${config.security.wrapperDir}/wivrn-server -f ${config.services.wivrn.config.file}";
```
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480752
base-commit: 8bd08312ad6d39b8e96eb4fb4cf0b63f3ac551f7
