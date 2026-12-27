From: "KonradFronsdal" <KonradFronsdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dwl: refactor dwl module and add new option
Date: Sun, 27 Dec 2026 15:51:56 +0000
Message-ID: <608108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608108
X-GitHub-Login: KonradFronsdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227155156.Ks0NiLEuLGCEPwhBdw8VrwdhExK_Ny6AEdu9yWp-dwg@z>

I have done a refactor of the dwl module:
- Updated descriptions to fit usage better.
- Updated `extraSessionCommands` to set `XDG_CURRENT_DESKTOP` variable to `dwl` by default as many users typically use TTY instead of greeters.
- Updated commands to use `/nix/store` paths instead of `$PATH`.
- Updated `dwlSession` with an override instead of using an unnecessary `pkgs.symlinkJoin`.
- Added a new `startupCommand` option which allows users to write their own startup commands passed to `dwl -s`.
- Removed `/etc/xdg/dwl-session` in favor of new `/nix/store` path to not pollute `/etc/xdg`.

I made this PR to allow users specifying their own startup command (as ArchWiki has an [example](https://wiki.archlinux.org/title/Dwl#Usage) of). I believe this PR is good because it allows users to customize their dwl configuration further using this module as it is a "hackable compositor", as well as removing some unnecessary parts.

This PR was written and tested by me, code was influenced by other NixOS modules where I found similar code through https://grep.app/ at the NixOS/nixpkgs repository. I would also like to note Google search assistant, though I am not really sure as it sometimes mentioned functions I could use which I then researched through aforementioned *grep.app*.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608108
base-commit: df45645807855e274cab923776314795b327b3b4
