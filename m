From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] python: performance cleanups
Date: Tue, 24 Nov 2026 19:50:29 +0000
Message-ID: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124195029.v6xQfXSOrZo6lleBxneQWd7eBi-MHrFYlxarv2ctniI@z>

This notably removes `extendDerivation` from every single python package, which is quite bad for performance. Instead, we simply do the checking at eval time. Two packages failed these evaluation checks, so they're cleaned up in prior commits.

Now that these checks always pass, we can consider only running these checks in CI. However, it's not clear how to best gate it - `meta.problems` would still trigger every time, and I don't want to use `config.checkMeta`. So I just added a TODO comment.

Finally, note that ccba20226b99e22dae59aa1025fa903037dc9ea9 is a bit of a readability regression. I'll drop it if requested.

Stats diff for `nixos-rebuild-ng` as a representative python package:
```json
{
  "attrset": {
    "lookups": "-1.05%",
    "merges": "-0.27%",
    "mergeCopies": "-0.02%"
  },
  "list": {
    "concats": "-2.43%"
  },
  "parser": {
    "expressions": "+0.01%"
  },
  "memoryBytes": {
    "envs": "-0.7%",
    "list": "-1.64%",
    "sets": "-0.05%",
    "symbols": "+0.05%",
    "values": "-0.47%",
    "total": "-0.23%"
  },
  "speed": {
    "primops": "-0.27%",
    "functionCalls": "-0.88%",
    "thunksMade": "-1.05%",
    "thunksAvoided": "-0.27%"
  }
}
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592689
base-commit: 1b60685a40332e48a7e1da1ee1c3d78cecc23198
