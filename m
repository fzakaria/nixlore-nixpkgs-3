From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Fri, 06 Nov 2026 17:30:00 +0000
Message-ID: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106173000.AES610Ji4QEbp1OXbB49PkGBvst7NRbDOoFBHRYTezs@z>

Supersedes: #511639, #517910, #580591, #582981, #600325

updates:
 - devpi-common: 4.1.1 -> 4.1.2
 - devpi-client: 7.2.1 -> 7.3.0
 - devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.2.0
 - devpi-server: 6.20.3 -> 6.21.0
 - devpi-web: 5.1.1 -> 5.2.0

the individual pull requests #511639, #517910, #580591 and #582981 partly fail in CI, because they interdepend on the updates of the others

removes no longer used `tomli` dependency

disables `test_markdown_description_with_content_type` test, because it's broken upstream and `test_doczip_uploaded_hook` because it is
[unreliable](https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6703499877)

AI-usage: This is my own manual work, I did not use any type of AI for it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584100
base-commit: ad10ecd0aeaf9bec0722e03b36e7d529fd5caacb
