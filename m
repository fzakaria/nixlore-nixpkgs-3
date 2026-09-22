From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 22 Sep 2026 08:07:13 +0000
Message-ID: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260922080713.1mS7WQgE1EXYYKtyurTvqDZZcs-lk6X3nTCv4mAe1aE@z>

This pull request adds options for specifying custom actions and filters or overriding existing ones, replacing manually doing so via `environment.etc` as suggested in #241321.
I will update the [Wiki](https://nixos.wiki/wiki/Fail2ban) after this pull request has been merged.

The generated files have a `.local` file extension to allow overriding the ones provided by fail2ban, where missing `.conf` files are ignored by fail2ban (verified by extending the tests).
They are also added to `restartTriggers` to ensure fail2ban is restarted on change.

There is a slight change in behavior since existing filters specified via `services.fail2ban.jails.<name>.filter` now have different names, to prevent clashes with existing ones.
Since the names of those filters where never specified I think that this does not break backwards compatibility.

While extending the tests I noticed (and fixed) a bug that resulted in `filter` values consisting of a string referencing an existing filter to be replaced by the name given to the corresponding inline filter, which was probably caused by mistaking the `filter` attribute with the `builtins.filter` function.
This was noticed in f22a652424ab579c3e90fb7c948dcb4c44a69d72 but the resulting pull request was aborted.
Considering this feature being half-broken for almost a year, replaced by the new options and ignored in the [example](https://search.nixos.org/options?channel=26.05&query=services.fail2ban.jails&type=options#show=option%253Aservices.fail2ban.jails) and [Wiki](https://nixos.wiki/wiki/Fail2ban) I am thinking about deprecating and removing it later.

Resolves #241321, resolves #288436

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565770
base-commit: 45efa6ee2e136969fc7ef802f1754397b9265f41
