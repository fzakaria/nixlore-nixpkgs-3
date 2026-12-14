From: "grace-lovelace" <grace-lovelace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vcs2l: add vcsTools argument for the tools on vcs's PATH
Date: Mon, 14 Dec 2026 23:12:10 +0000
Message-ID: <602549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602549
X-GitHub-Login: grace-lovelace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214231210.rUH4VEosMfdAde3B7spi5oMJRX0h4s4lrZWYyCnRt0A@z>

Updates to the package signature to add the `vcsTools` argument for the tools on `vcs`'s `PATH`, which permits a user to configure which VCS packages they wish to be in the closure through a simple override. Users who only need some of the tools shouldn't carry the rest. If a tool is left out, `vcs` then uses whatever is on the user's PATH, and fails with a clear "Could not find 'git' executable" if it isn't there.

The defaults are unchanged, so the derivation is identical and there should be 0 rebuilds. I noted that `mercurial`, which is supported by `vcs2l`, was not included in the original closure. I opted not to update the default closure, but I did leave a comment that it is an option.

Example usage with reduced tool closure scope:
```nix
vcs2l.override { vcsTools = [ pkgs.git ]; }
```
Example usage with `git` and `mercurial` only:
```nix
vcs2l.override { vcsTools = [ pkgs.git pkgs.mercurial ]; }
```
Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602549
base-commit: 8d6fe94ee7f9af88c9621c777a6f12f5d90aec31
