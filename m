From: "GabrielMatozo" <GabrielMatozo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gronx: init at 0.4.4
Date: Sun, 20 Dec 2026 13:43:50 +0000
Message-ID: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134350.sFMPIaGywIdE9jTF6kMA2AbCy1r56x_8Bgpfdk1gAC4@z>

## Description of changes

Adds [`gronx`](https://github.com/GabrielMatozo/gronx) v0.4.1, a fast, safe Rust port of [`gron`](https://github.com/tomnomnom/gron): it flattens JSON into greppable assignments (`json.user.name = "Ada";`) and rebuilds JSON with `--ungron`.

- Drop-in CLI flags and byte-identical output with upstream gron v0.7.1 (checked in CI against a 13-document corpus plus `--ungron` round-trip)
- `#![forbid(unsafe_code)]`, streaming flatten API, hard limits on nesting depth, array index and line length
- ~0.9 MiB stripped core binary, ~1.1 MiB with the `completions,man` features this package enables; URL input is behind an opt-in `url` feature, so the default build pulls no TLS/HTTP dependencies
- Installs shell completions (bash/zsh/fish), the man page, and wrapper scripts (`gronx-to-csv`, `gronx-to-yaml`, `gronx-to-toml`, `gronx-diff`, `gronx-validate`, `gronx-jq`)

Also adds the maintainer entry for `GabrielMatozo`.

The source hash was computed from the v0.4.1 GitHub release tarball using a NAR-hash script validated against the previous v0.4.0 `fetchFromGitHub` hash in this PR. I don't have Nix available in this environment, so I couldn't run `nix-build` locally.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - [ ] Tests included
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605067
base-commit: 95bbc2f0f77ff15680ae9bc7b59eb482dbea935b
