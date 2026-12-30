From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cpuminer-cryptonight: drop
Date: Wed, 30 Dec 2026 15:49:33 +0000
Message-ID: <609481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609481
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230154933.rDKzwLY9hoIFPaDDqVfrOoaHkdxak4EXODVmLUenun4@z>

This module has been broken since 2022, when pkgs.cpuminer-multi was dropped. Since then, enabling it does not evaluate.

# Reproduction
```
$ git fetch https://github.com/LucasFA/nixpkgs drop/nixos-cpuminer-cryptonight
git checkout FETCH_HEAD~1 # Before the PR
```
Before the PR:
```nix
nix-instantiate ./nixos -A system --arg configuration '{
  boot.isContainer = true;
  system.stateVersion = "26.11";
  services.cpuminer-cryptonight = {
    enable = true;
    url = "stratum+tcp://localhost:3333";
    user = "me";
  };
}'
```
```nix
       error: attribute 'cpuminer-multi' missing
       at /home/lucasfa/dev/01_nix/nixpkgs/nixos/modules/services/misc/cpuminer-cryptonight.nix:61:24:
           60|       serviceConfig = {
           61|         ExecStart = "${pkgs.cpuminer-multi}/bin/minerd --syslog --config=${confFile}";
             |                        ^
           62|         User = "nobody";
```
After the PR, the same command,
```
error:
       Failed assertions:
       - The option definition `services.cpuminer-cryptonight' in `/home/lucasfa/dev/01_nix/nixpkgs/nixos/default.nix' no longer has any effect; please remove it.
       The corresponding package was removed from nixpkgs in 2022.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Issue and nix patch were found by Opus 5.6, [more context](https://github.com/LucasFA/nixpkgs/pull/49)
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609481
base-commit: 5f94d50ef45272ec58469993d51726cd9f976d7d
