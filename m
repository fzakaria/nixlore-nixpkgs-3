From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskopen: 2.0.3 -> 2.0.3-unstable-2026-05-21
Date: Fri, 18 Dec 2026 22:44:35 +0000
Message-ID: <604436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604436
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218224435.SFTR95oCnmUrAnjnxxTa_ZxTjm8SCX1VZKdNQYeneKc@z>

Use taskopen 2.0.4, that has not been released or tagged. This version of taskopen removes a dependency that broke the package.

https://github.com/jschlatow/taskopen/blob/24a49a369bdfb6cb13fa8e9f288ff4b15a3b01f3/NEWS#L1

The package is thus repaired.

To make `nim_lk` work and generate this `lock.json`, I had to fix dependencies to specific revisions and make and other small fixes to the `taskopen.nimble`:  https://github.com/jschlatow/taskopen/compare/master...locnide:taskopen:fixes-and-nim_lk-trick-for-nixpkgs
I’ve explained it in a comment. An update script would be better but too much work for now.

I also wrapped the executable so that the scripts can be used : the default `taskopenrc` uses two of them.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604436
base-commit: bb77baec5863b2153a503ffa4255f451190e9e5a
