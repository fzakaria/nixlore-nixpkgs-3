From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 01:09:58 +0000
Message-ID: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221010958.4W9a7nPPEXz1KuTRxc063R1grstVpSAK9f2EvSJf02k@z>

Isolates Gotenberg & Tika as recommended by Paperless-NGX upstream, see https://github.com/paperless-ngx/paperless-ngx/commit/6e7154ef648359bc8d042dc5d2f4be31654f2b90, when having them configured by the paperless NixOS module. Isolation = prevent access to the Internet for those services & their dependencies (e.g. Chromium & LibreOffice).

I tested the changes not yet directly (excluding NixOS test), [through I have applied the same changes to my own Paperless instance soon](https://github.com/Zocker1999NET/server/commit/9f799dc58a87cb0d8cb5a4f9a473045a79b5db4a) (running NixOS 26.11). I decided for opening the PR now to allow others to review it more quickly.

As by-product, introduces new options for Gotenberg & Tika modules allowing direct users of these modules to apply the same isolation

I'm unsure whether this needs a CHANGELOG entry, I let the maintainers decide that.

I suggest backporting those changes to NixOS 26.11.

Pinging maintainers of Paperless module: @leona-ya @SuperSandro2000 @erikarvstedt @Atemu @ctheune

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605296
base-commit: 60de194ac424df6c3e05d66179667dc3e57ce838
