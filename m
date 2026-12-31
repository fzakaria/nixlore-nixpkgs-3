From: "zimtechmeister" <zimtechmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pangolin: fix ACME cert sync permissions
Date: Thu, 31 Dec 2026 00:03:33 +0000
Message-ID: <609625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609625
X-GitHub-Login: zimtechmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes ACME cert sync permissions between `traefik.service` and `pangolin.service` and extends `nixosTests.pangolin` to verify ACME cert sync without errors.

Pangolin enables `flags.enable_acme_cert_sync` by default and polls `config/letsencrypt/acme.json` every 5 seconds as user `pangolin`, while Traefik owns `config/letsencrypt` (`0700`) and enforces `0600` on `acme.json` (rejecting POSIX ACLs as well). This adds an unprivileged `pangolin-acme-sync.path` and oneshot service running as `traefik:fossorial` that atomically mirrors `acme.json` to `/run/pangolin-acme-sync/acme.json` (`0640 traefik:fossorial`, initialized to `{}`) and points `services.pangolin.settings.acme.acme_json_path` there by default (only enabled when `enable_acme_cert_sync` is active and using the default synced path without `acme_http_endpoint`).

*Disclosure: Code and PR summary were assisted by Antigravity (Gemini 4 Neon) and reviewed/approved by me.*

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
  - [x] [NixOS tests] in [nixos/tests]. (`nixosTests.pangolin`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609625
base-commit: 0a9f004ccab30ae5b6630fc1c0ea3148ad7849c6
