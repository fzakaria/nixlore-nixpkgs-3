From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] conveyorbelt: init and replace devmode
Date: Fri, 04 Dec 2026 12:55:01 +0000
Message-ID: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204125501._B2IH04eC8oRMW6xOViVJhPuv-CjVvXsmyRI2z1yi6k@z>

Back in 2023 I wanted to contribute to this ecosystem's documentation.
The first thing that bothered me is the dev experience.
After making a change I had to execute a command and after that succeeded, reload the browser.
Oh, and I had to open the browser and browse to the correct file, as well.

So, in #243062 @alejandrosame and I made a bash script that kind of does that for us.
It was called devmode.
The following year @fricklerhandwerk made devmode reusable in #354556,
last year @eljamm fixed a bug in #404401 and @dtomvan refactored and modernized it in #409766.

Throughout that time I was fumbling with attempts at making a Nix-powered docs authoring library.
In that context, I made [htnl](https://htnl.molybdenum.software/).
And in that context as well, I wanted a pleasant and reliable tool.
So, in an epic detour into systems programming with Rust, @brainrake, @shivaraj-bh and I made [molybdenumsoftware/conveyorbelt: Static server & watch➜exec➜reloader for web dev; stack-agnostic; hand coded 🦀](https://github.com/molybdenumsoftware/conveyorbelt) (shoutout also to @fkeglevich and @MadeInShineA).
We hope it helps you in your projects.

This pull request adds a conveyorbelt package and replaces devmode.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597489
base-commit: 3d57c0aae6b5f0c11c487beff86fba74f9776f51
