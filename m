From: "Daaboulex" <Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/ananicy: default to ananicy-cpp and ananicy-rules-cachyos
Date: Wed, 16 Dec 2026 15:46:03 +0000
Message-ID: <603242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603242
X-GitHub-Login: Daaboulex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216154603.ajPcQiblXCTwk1ty6uY83rjZmgt_XIoDGn66EtgsC3E@z>

## Summary

Both `services.ananicy.package` and `services.ananicy.rulesProvider` default to a non-existent package that was removed in #541881. Since then, enabling the module without setting both options fails to evaluate:
```
error: 'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead.
```
This changes the defaults to `ananicy-cpp`, the remaining implementation, and `ananicy-rules-cachyos`, the remaining rules package. The module itself notes that ananicy-cpp ships no rules of its own.

Tested with a NixOS VM that only sets `services.ananicy.enable = true;`. Before the change, it fails to evaluate. After it, ananicy-cpp starts with the CachyOS rules loaded.

I found this while testing for #603237. The same defaults are on release-26.11.

AI disclosure: this change and its tests were prepared with Claude Code (Claude Opus 5.5), and I reviewed and tested them.

cc @Artturin @JohnRTitor

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603242
base-commit: 4fbc7574f8dff24f1c5ab4087b91369e2e1cfb57
