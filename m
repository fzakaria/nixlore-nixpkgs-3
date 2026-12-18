From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] retroshare: switch from libgnome-keyring to libsecret
Date: Fri, 18 Dec 2026 09:07:22 +0000
Message-ID: <604114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604114
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/RetroShare/RetroShare/pull/1249

At startup I get:
```
❯ ./result/bin/retroshare                                                                                         10:04:54
I 1797584708.810 libretroshare version: 0.6.7

RetroShare:: Successfully installed the SIGPIPE Block
Hashed main executable: 68d3cc7d2b18faaacec75b2b13b9a4eb883c7d12
I 1797584708.810 static bool RsAccountsDetail::defaultBaseDirectory() /home/user/.retroshare
I 1797584708.810 PGPHandler: Initing pgp keyrings
I 1797584708.810   pubring file: /home/user/.retroshare/pgp/retroshare_public_keyring.gpg not found. Creating an empty one
I 1797584708.810   Pubring read successfully
I 1797584708.810   Secring file: /home/user/.retroshare/pgp/retroshare_public_keyring.gpg not found. Creating an empty one
I 1797584708.810   Secring read successfully
E 1797584708.810   private trust database not found. No trust info loaded.

I 1797584708.810 RsAccounts: parsing existing accounts.
E 1797584708.810   getAvailableAccounts() Skipping Invalid sized dir: pgp
Finding PGPUsers
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604114
base-commit: 63fb122aa6928e00cab7987c6b45caf8174dcadd
