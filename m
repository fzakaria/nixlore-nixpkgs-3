From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] portable `argv` construction
Date: Wed, 04 Nov 2026 22:10:55 +0000
Message-ID: <583340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104221055.DmDI9sraaeYAo3Q7ibyEU40AndS6JD1CM8iOfD-bBpg@z>

Factor out programs' command line options for use outside of NixOS (or modular services for that matter), not unlike [wrappers](https://github.com/Lassulus/wrappers)' `flags`.

Closes #554965.

Adds:

- `lib.genericModules.command-line`: `argv`-building logic factored out from modular services
- `lib.modules.commandTree`: makes a tree of modules from the files in a directory
- lets a few services (NixOS, modular services) to use this (`ghostunnel`, `wstunnel`, `litellm`)
- docs in the Nixpkgs manual, chapter "Generic": the options of `lib.genericModules.command-line`, and the section "Modules of a package"

## Relation to other PRs

#577887 uses the same layout and the same `portable` prefix for configuration files. Both PRs add the section "Modules of a package" to the Nixpkgs manual. The branch [`portable-argv-config`](https://github.com/KiaraGrouwstra/nixpkgs/tree/portable-argv-config) merges both PRs. There, `services.filebrowser` imports the command module and the configuration file modules, and `settings` has the contents of the configuration file.

## Evaluation cost

In the Nixpkgs CI evaluation of the package set, thunks increase by 0.0021%, function calls by 0.0019% and GC allocation by 0.0012%. The CPU time does not increase (25.64 s before, 25.60 s after).

This CI evaluation does not show the cost of a NixOS system, so I also measured a system with `documentation.enable = false`:

| System | Thunks | Function calls | GC allocation |
| --- | --- | --- | --- |
| minimal | +0.02% | +0.02% | +0.01% |
| `ghostunnel`, `wstunnel` and `litellm` enabled | +0.12% | +0.12% | +0.09% |
| 100 modular service instances | +0.36% | +0.37% | +0.24% |

The changes to `lib` add 1 thunk to a minimal system. Each of the three NixOS modules adds approximately 392 thunks when it is disabled. Each modular service instance adds 233 thunks, which is approximately 2% of the cost of the instance.

The CPU time of these systems shows no measurable change, but this result is weak. In 12 runs of each system with base and head in alternating order, the difference between a pair of runs has a standard deviation of 0.66 s to 0.90 s on approximately 3 s, and head was slower in 5, 5 and 7 of the 12 pairs. The thunk and function call counts are the same in each run, so they are the better measure.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]: `ghostunnel`, `ghostunnel-modular`, `podman-tls-ghostunnel`, `wstunnel` and `litellm`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality: `lib/tests/modules.sh` and `lib/services/test.nix`. The Nixpkgs manual and the NixOS manual build.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

I used Claude to assist on the code and prose, including documentation and commit messages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583340
base-commit: ef105f20e93209e0be96ee7c531036a4769a0299
