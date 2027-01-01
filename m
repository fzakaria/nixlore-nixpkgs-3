From: "Liu-bits" <Liu-bits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libmysqlclient: 3.3.5 -> 3.4.12
Date: Fri, 01 Jan 2027 08:47:52 +0000
Message-ID: <610082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610082
X-GitHub-Login: Liu-bits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default mariadb-connector-c in nixpkgs is still 3.3.5 from 2023 and the package has no maintainer. Upstream is on 3.4.12 now, which includes a long list of memory-safety fixes (the 3.4.12 notes alone fix several overflows and out-of-bounds reads in dynamic column and compression handling).

This adds a 3_4 variant at 3.4.12 and points libmysqlclient / mariadb-connector-c at it. The 3_1/3_2/3_3 variants stay as they are for anything pinned to them.

Two packaging fixes were needed for 3.4:
- mariadb_config.c now builds with -Werror=format-extra-args, and our postPatch replaced the %s placeholders in INCLUDE/LIBS/PLUGIN_DIR with absolute store paths, leaving printf with too many arguments. The replacements now use %.0s so the argument is consumed and the printed output is unchanged.
- Added a passthru.updateScript for the 3.4 variant so future bumps can be automated; the version lives in 3_4.nix, which is why the update bot could not bump this before.

I also added myself as maintainer. I do backend work with MySQL/MariaDB clients and can keep this package current. Note the maintainer-list entry is the same one as in #609858; whichever merges first, I will rebase the other.

One behaviour change worth knowing: Connector/C 3.4 enables SSL by default in mysql_init, so clients connecting to a server without TLS may need to opt out explicitly.

Disclosure per the automation/AI policy: an LLM assistant helped prepare this update. The diff was reviewed line by line and the package was built and checked before submitting; I am responsible for the change and for keeping the package maintained.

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

Built `mariadb-connector-c_3_4` (out and dev) on x86_64-linux. `mariadb_config --include/--libs/--plugindir` print the expected store paths, and libmysqlclient.so / mysqlclient.pc are present. aarch64-linux, darwin and the downstream rebuilds were not tested locally; this targets staging because of the rebuild count.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/610082
base-commit: f930bb533c68dbd9c4b31b4d783362d0eac02317
