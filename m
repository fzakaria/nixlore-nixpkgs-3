From: "lukasgierth" <lukasgierth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] purple-ssh: init at 3.35.0
Date: Fri, 13 Nov 2026 09:06:10 +0000
Message-ID: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113090610.ITAisL890KKB2ImqzHK1epHC-MvW5x9MZJ9zCHcsouY@z>

## Description

Adds [`purple`](https://getpurple.sh) (`erickochen/purple`, crates.io
`purple-ssh`) — a terminal SSH manager and SSH config editor in Rust. It
keeps `~/.ssh/config` in sync with cloud providers, monitors live tunnels,
does scp transfers, key pushes and Vault SSH certificates.

The attribute is `purple-ssh` (upstream's crate name) rather than `purple`,
which in nixpkgs reads as libpurple; the binary is `purple`.

Package summary:

- `rustPlatform.buildRustPackage`, `__structuredAttrs = true`, `cargoHash`
  (no git/path deps in `Cargo.lock`).
- System OpenSSL via `env.OPENSSL_NO_VENDOR = 1` + `pkg-config`; upstream
  only vendors it for musl.
- Shell completions for bash/fish/zsh via `installShellFiles`.
- `doCheck = false`, matching upstream's own flake: the suite needs `$HOME`,
  `~/.ssh`, a working `ssh` binary and serialized `PATH` mutation.
- Runtime wrapper adds `openssh` to `PATH` — `ssh`/`scp`/`ssh-keygen`/
  `ssh-add` back every core action and are a declared runtime dependency
  upstream (`depends=('gcc-libs' 'openssh')` in its AUR PKGBUILD). `tmux`,
  `lsof`, container runtimes, `vault` and cloud CLIs stay user-provided.
- `passthru.updateScript` = `nix-update-script { }`; tags are `v3.34.2`.
  Note for future bumps: `nix-update` handles `version`/`src`, `cargoHash`
  needs to be recomputed.
- New maintainer entry `lukasgierth`, in its own commit, required by
  `meta.maintainers`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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

Smoke tests run locally (`nix-build -A purple-ssh`):

```
$ result/bin/purple --version
purple 3.34.2
$ result/bin/purple --help        # prints usage, all subcommands
$ HOME=$(mktemp -d) result/bin/purple --list
No hosts configured. Run 'purple' to add some!
$ env -i result/bin/purple --version     # wrapper is self-sufficient
purple 3.34.2
$ env -i result/bin/purple --connect nosuchhost --config /tmp/empty-ssh-config
Can't open user config file /tmp/empty-ssh-config: No such file or directory
[ERROR] [external] SSH connection failed: nosuchhost (exit 255)
```

The last one is the wrapper check: with an empty ambient `PATH`, `purple`
still finds OpenSSH and reaches the actual ssh error path.

Completions installed: `share/bash-completion/completions/purple.bash`,
`share/fish/vendor_completions.d/purple.fish`, `share/zsh/site-functions/_purple`.

`nixpkgs-vet` validates against current master.

### AI disclosure

Produced with LLM assistance (goose, `deepseek/deepseek-v4.1-flash-1017`,
via OpenRouter); both commits carry an `Assisted-by:` trailer. The derivation
and the commits were reviewed by me, the build and the smoke tests above were
run locally, and I can answer questions about the package.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587566
base-commit: d9e47f32b10b196841ed4c3276f900bed1c4a344
