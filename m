From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.strings.toCamelCase: rewrite for performance
Date: Sun, 11 Oct 2026 02:59:14 +0000
Message-ID: <572672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572672
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261011025914.ps4kIF8O6QSmXLlfLEUdwCkxHM6qr-rWPhK_AmenOno@z>

Is this necessary? I hope not. `toCamelCase` is used exactly once inside nixpkgs. But if we're shipping it, we might as well make it good.

And good I've made it! The previous definition used `splitStringBy`, which is an _evil_ function that triggers a function call on every single characters. The new code is just some relatively simple and well-commented regex.

And the numbers pay off. Running `toCamelCase "this-string-is-in-kebab-case"`, we get an impressive stats diff:
```json
{
  "attrset": {
    "lookups": "-44.44%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": "-100%"
  },
  "parser": {
    "expressions": "-27.03%"
  },
  "memoryBytes": {
    "envs": "-69.96%",
    "list": "-61.5%",
    "sets": "-8.35%",
    "symbols": "-2.29%",
    "values": "-27.78%",
    "total": "-28.31%"
  },
  "speed": {
    "primops": "-74.6%",
    "functionCalls": "-84.68%",
    "thunksMade": "-36.02%",
    "thunksAvoided": "-85.16%"
  }
}
```
But that's not even one of the good benchmarks! The rewrite is careful to ensure that if the string is already in camel case, it never splits at all, and so very little work has to be done. Running `toCamelCase "thisStringIsAlreadyInCamelCase"`, the numbers are even better:
```json
{
  "attrset": {
    "lookups": "-72.22%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": "-100%"
  },
  "parser": {
    "expressions": "-27.03%"
  },
  "memoryBytes": {
    "envs": "-78.4%",
    "list": "-97.76%",
    "sets": "-8.35%",
    "symbols": "-2.29%",
    "values": "-40.96%",
    "total": "-36.38%"
  },
  "speed": {
    "primops": "-98.32%",
    "functionCalls": "-98.24%",
    "thunksMade": "-39.91%",
    "thunksAvoided": "-98.5%"
  }
}
```
These aren't false wins, by the way. That's -300 primops for the second one, and -20kb of memory. Imagine how bad it would be on a longer string!

The original function has some edge cases which I added tests for and propagated to the rewrite. Behavior _should_ be identical but it's very possible I missed something. Feel free to check my work.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572672
base-commit: 1b60685a40332e48a7e1da1ee1c3d78cecc23198
