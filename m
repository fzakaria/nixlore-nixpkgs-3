From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types: expose `bounds` on numeric types
Date: Fri, 01 Jan 2027 14:32:47 +0000
Message-ID: <610169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610169
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101143247.FtpOeRMtPLiF2WTup9SFHYUrfXlo79a-YEx3yyQvlw0@z>

Numeric types such as `types.port` and `types.ints.between 1 10` know their range, but keep it only in the `check` function and in the description text. A tool that reads types cannot get the limits without a hardcoded table. This gap came up in the review of the JSON Schema export: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4593128925

This PR adds a `bounds` attribute to the types in `types.ints` and `types.numbers` that have a range, and thus also to `types.port`:

| type | `bounds` |
|---|---|
| `ints.between a b`, `numbers.between a b` | `{ min = a; max = b; }` |
| `ints.{u8,u16,u32,s8,s16,s32}`, `port` | `min` and `max` of the type |
| `ints.unsigned`, `numbers.nonnegative` | `{ min = 0; }` |
| `ints.positive` | `{ min = 1; }` |
| `numbers.positive` | `{ exclusiveMin = 0; }` |

`min` and `max` are inclusive. A limit that does not apply is absent, and types without a range, such as `int`, do not have `bounds`.

- Type checks, descriptions and type merges do not change.
- `addCheck` keeps the `bounds` of its base type. They stay correct, because the new type accepts only a subset.
- `bounds` is not in `functor.payload`, because that would change how two declarations of the same option merge. At this time, a merge of two such types gives a plain `int` or `number` without the range check. The merged type thus also has no `bounds`.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

Assisted-by: Claude:claude-opus-5-6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610169
base-commit: 41b72d71dcd37218ba49ae26e11612cbf2e44417
