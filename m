From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sshfs: fix `optional-dependencies` eval
Date: Sat, 19 Dec 2026 10:37:10 +0000
Message-ID: <604600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604600
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:
```
$ nix-instantiate -A python3Packages.sshfs.optional-dependencies
error:
       … while evaluating the attribute 'libnacl'
         at pkgs/development/python-modules/sshfs/default.nix:43:5:
           42|     gssapi = [ asyncssh ] ++ asyncssh.optional-dependencies.gssapi;
           43|     libnacl = [ asyncssh ] ++ asyncssh.optional-dependencies.libnacl;
             |     ^
           44|     pkcs11 = [ asyncssh ] ++ asyncssh.optional-dependencies.pkcs11;

       … in the right operand of '++'
         at pkgs/development/python-modules/sshfs/default.nix:43:31:
           42|     gssapi = [ asyncssh ] ++ asyncssh.optional-dependencies.gssapi;
           43|     libnacl = [ asyncssh ] ++ asyncssh.optional-dependencies.libnacl;
             |                               ^
           44|     pkcs11 = [ asyncssh ] ++ asyncssh.optional-dependencies.pkcs11;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'libnacl' missing
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604600
base-commit: fbdb1d34e14a9a84a4ea628ab19695f6f5db3f4d
