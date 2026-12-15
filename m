From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gitlab: 19.5.10 -> 19.6.4
Date: Tue, 15 Dec 2026 06:05:07 +0000
Message-ID: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215060507.PBhfgTAX7d_Oqwy9aLKd-p93g-mSHmF0vWWZNSzI5zI@z>

The presence of a Gemfile with a CVE can trigger automated security scanners, causing local copies of nixpkgs to alarm.

Bumping to a version that clears the CVE.

Part of #351833, Refs #547730
CVE-2026-126186 (GHSA-v924-7rp8-4mxh), CVE-2026-66066 (`activestorage` 7.2.3.1 -> 8.0.5.2)
Sibling updates: `gitaly`, `gitlab-workhorse`, `gitlab-pages`, `gitlab-kas` -> `19.6.4`; `gitlab-shell` -> `14.61.0`; `gitlab-elasticsearch-indexer` -> `5.15.0`

Changelog: https://gitlab.com/gitlab-org/gitlab/-/blob/v19.6.4-ee/CHANGELOG.md
Assisted-by: Google Gemini 4

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`nix-build -A gitlab -A gitaly -A gitlab-workhorse -A gitlab-shell -A gitlab-pages -A gitlab-kas -A gitlab-elasticsearch-indexer`; `nix-instantiate` for `gitlab-ee`)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. (`nix-instantiate -A nixosTests.gitlab`; host lacks `/dev/kvm`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602647
base-commit: a7c2154d870124554730f7aa94ae4ffe0cd0a0a3
