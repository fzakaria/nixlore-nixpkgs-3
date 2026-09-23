From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Wed, 23 Sep 2026 17:58:47 +0000
Message-ID: <566279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923175847.MJlEaxIOUJUfUhZONbdIrbNHPU5v6hbOkpbjcQGG6b0@z>

This pull request adds `opengym` ([GitHub](https://github.com/DuarteSantos8/openGym), [self-hosting docs](https://opengym.duarte-santos.ch/docs.html#selfhost)), the self-hosted server for the openGym app, at version 1.4.7.

The self-hosted server is an API that, paired with a reverse proxy, serves the web app for tracking gym routines and workouts. I have included a `reverseProxy` option supporting both Caddy and Nginx to serve the web app directly, as well as an `update.sh` script so `nixpkgs-update` can bump both the API and frontend hashes automatically.

The openGym repo has (as of right now) over 28k stars on GitHub, and I can confirm that the web app works as I've been successfully using the package and module for a few months now.

> [!NOTE]
> The built-in exercise stills and animations (`catalogue/media/`) are licensed from Gym Visual for use in openGym only and are **not** covered by openGym's AGPL-3.0 license (nor redistributable as a standalone media pack).
>
> To keep `opengym` and `opengym.frontend` strictly `agpl3Only`, the exercise media has been split into `opengym.media` under `lib.licenses.unfree` (`redistributable = false`) and exposed as an opt-in `services.opengym.exerciseMediaPackage` option (defaulting to `null`). I am also currently in touch with the upstream author to confirm the best way to handle this long-term.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566279
base-commit: 4acbfe3a56c932a702fdf17276f3279a681faa42
