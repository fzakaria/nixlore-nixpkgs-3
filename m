From: "gmarti" <gmarti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] datadog-integrations-core: allow setting the version of extra integrations
Date: Fri, 18 Dec 2026 11:44:10 +0000
Message-ID: <604177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604177
X-GitHub-Login: gmarti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't build the elastic integration because it defaults to the version of the integrations-core tag (7.70.2)

This MR provides a way to setup the version of an integration

The existing syntax is still working and default integration are not changed

 `services.datadog-agent.extraIntegrations.elastic = { version = "9.0.1"; };`

  AI disclosure: the code change was written with Claude Code; see the Assisted-by: trailer on the commit. I reviewed it, and the default datadog-agent drvPath is unchanged (checked with nix eval).

  Things done

  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
  - [x] Follows the [automation/AI policy].
  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] Basic functionality of all binary files, usually in ./result/bin/.
    - [ ] Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
    - [ ] [Package tests] at passthru.tests.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604177
base-commit: 13025af01f69a40e0d97d48e22f282edbeaf95d8
