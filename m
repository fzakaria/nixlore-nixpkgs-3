From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Sat, 21 Nov 2026 05:45:38 +0000
Message-ID: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054538.rqVvLGuvyIgR0P0baqWo5AG3L8WtRLQxMQkS9YG35Rk@z>

`finalPackage` is a better way to wrap up the final overrides. Movim can technically support both 80 + 443 simultaneously for almost all functionality—which we use since it gives NixOS users the choice to pick either or both (such as supporting retrocomputing that doesn’t have access to the latest TLS crypto algorithms)—but if trying to make a public post, one of these schemes needs to be deemed canonical to be a make a valid Atom feed item. The way Movim is coded + does validations, if a valid Atom feed item can’t be created, the post fails to be allowed to go public.

I tried to get the validator to just pass in a pull request upstream, but it was closed to point out the Atom feed issue. There isn’t a solid solution without some retooling upstream to allow `DAEMON_URL` vs. a doesn’t-yet-exist `PUBLIC_POST_URL` to cover the schemeless scenario. The new `canonicalScheme` option can be used if the user wants public posts (everything else works) with a warning when it’s left null (default). There isn’t a good heuristic to guess if the user wants the canonical scheme to be `http` or `https`—hence making the user choose (or not as social posts aren’t the primary goal anymore vs. all the chat features to make in _the_ XMPP competitor to proprietary Discord).

Broken out in hopes of review:

closes #609273 closes #609274 closes #609278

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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591174
base-commit: 1e83e8e5beccf2eef383524261d1558225a3d083
