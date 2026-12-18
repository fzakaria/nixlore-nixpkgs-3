From: "dehnert" <dehnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] utils.genJqSecretsReplacement: Allow naming credentials to facilitate fetching credentials from a secret managers over sockets
Date: Fri, 18 Dec 2026 19:03:01 +0000
Message-ID: <604352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604352
X-GitHub-Login: dehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218190301.3QBFKsoc_3uVNbAtM0IGiRIFA_RKeVduc-9naryvDm8@z>

This adds a new `credential` option to `genJqSecretsReplacement`. If set, it specifies the name of the systemd credential that is used. When loading from a *file*, this is merely aesthetic. However, systemd also supports loading credentials from a socket (see `LoadCredential=` in systemd.exec(5)), in which case the credential name (and requesting unit) is passed to the service listening on the socket. This option therefore facilitates fetching secrets from some form of secret manager service, by letting the admin specify a credential name that the secret manager is expecting to provide.

I use this to fetch secrets from Vault, using a service similar to the one in https://medium.com/@umglurf/using-systemd-credentials-to-pass-secrets-from-hashicorp-vault-to-systemd-services-928f0e804518

## Things done

Added a new `credential` option to `genJqSecretsReplacement`, and tests to verify that credentials are named as expected (with and without specifying the new option).

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

(I think possibly this warrants a NixOS release note, but I'm not sure and haven't yet tried to write one.)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604352`
Commit: `6e0406302d2a1a483dcde188b9db50a3fb39cefb`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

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
GitHub: https://github.com/NixOS/nixpkgs/pull/604352
base-commit: 5717fec439dc8cdce78f03b550b95739cc15651f
