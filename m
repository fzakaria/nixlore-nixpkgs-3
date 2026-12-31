From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/systemd/tmpfiles: reapply rules on every switch
Date: Thu, 31 Dec 2026 01:29:30 +0000
Message-ID: <609670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609670
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231012930.0xQXF3hc2vayzINq-rvS_4-dp1ucdo6Tb9Te0A_Tg-o@z>

Closes #365584.
Closes #538078.

Before NixOS 24.05, every switch ran `systemd-tmpfiles`. Since #271067, a switch only does so if the rules changed or if it is the first one after a boot. If something else deletes or changes a path covered by a rule, later switches leave it that way until the rules change or the system reboots.

This PR uses `partOf` to restart `systemd-tmpfiles-resetup.service` together with `sysinit-reactivation.target`, which is restarted by every switch. One side effect of this is that any service that declares `requires` on `systemd-tmpfiles-resetup.service` is now also restarted on every switch, but no module in-tree does this.

Rules that delete files, such as those of type `R` and `D`, now also run on every switch. I found two modules where this matters:

- `snips-sh` has a `D` rule that already deletes its database at every boot (bug). #609059 fixes this.
- `mattermost` has an `R` rule that empties the temporary directory of the running service. #610197 changes the rule to only run at boot.

Ideally both of these are fixed before this PR.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609670
base-commit: f138c404c5059a0b51eadacf0a8ebf00c8dbf596
