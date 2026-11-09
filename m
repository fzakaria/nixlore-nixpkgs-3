From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bifroest: init at 1.1.6, nixos/bifroest: init
Date: Mon, 09 Nov 2026 16:52:01 +0000
Message-ID: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109165201.Kj_2xLZHjJqRTkvqlmL-X3tdPPnROloT3CFt6p0xbQ4@z>

Requires #599238

Just narrowly avoiding a three-way package name conflict with [#548274](https://www.github.com/NixOS/nixpkgs/pull/548274) and [#521236](https://www.github.com/NixOS/nixpkgs/pull/521236).

Engity's Bifröst is a feature-rich SSH server that supports Oauth2 Device Authorization Grant as a login method. It is also a drop-in replacement for `openssh`, and supports sending remote users to a docker container instead of the host machine.

In short, it does a lot. I'm only using it for the oauth2 device flow feature and a host shell, so this module is tiny. In the future, we can expand it to include a more restrictive systemd service for those using Docker.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin **I need help with this. If you have a Darwin machine, please spare a build and run `bifroest version`.**
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. **We don't have passthru tests, but all we really need for this is a `versionCheckHook`.**
  - [ ] [NixOS tests] in [nixos/tests]. **I want to do a simple test to see if a demo server runs correctly. (A demo server is a Bifröst that allows anyone in with no authentication)**
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. **TODO**

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585575
base-commit: 2f6fed9875b8d19a3934ef81fae0c0a574ded22f
