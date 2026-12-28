From: "gildrb" <gildrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/beszel-hub: support data directories outside /var/lib
Date: Mon, 28 Dec 2026 12:26:28 +0000
Message-ID: <608449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608449
X-GitHub-Login: gildrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228122628.hurE0E2zODKTaKkO5tjkop-avwQ1ko6lguLcinUDL0M@z>

I encountered this Beszel issue while configuring it on my production NixOS server. I keep persistent service data for my self-hosted services under `/srv`.

The following configuration should work without any systemd overrides:
```nix
services.beszel.hub = {
  enable = true;
  dataDir = "/srv/beszel";
};
```
However, the module uses `baseNameOf cfg.dataDir` for `StateDirectory`. Since systemd resolves this relative to `/var/lib`, it provisions `/var/lib/beszel` instead of `/srv/beszel`, leaving the configured working directory unprovisioned.

This change uses a dedicated system user and tmpfiles to provision data directories outside the standard location. The existing behavior (`DynamicUser` and `StateDirectory`) is preserved for directories directly under `/var/lib`.

The NixOS test is extended to verify that the hub starts with a custom data directory, creates its database there, and does not create an unrelated directory under `/var/lib`.

Assisted-by: omp (OpenAI GPT-6.3 Astra) — research, code, testing, PR drafting and editing.

Tested with `nix-build -A nixosTests.beszel` (default and custom data directories).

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608449
base-commit: 87be88c7943e737163f6ea52c061ca6bbbb35ba4
