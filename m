From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] make-derivation: cleanup structuredAttrs logic
Date: Fri, 28 Aug 2026 20:54:26 +0000
Message-ID: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205426.UTVkH3K_Mdjnzgw2X08irbIsPM8NasyladTVfQkHNDs@z>

Previously made some cleanups to how structuredAttrs is computed, to avoid logic in the common case. This was done carefully to avoid mass rebuilds. Here, I'm bundling together structuredAttrs cleanups that cause rebuilds, but allow us to do less work.

Stats diff for `pkgs.firefox`:
```json
{
  "attrset": {
    "lookups": "-0.14%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": "-0.13%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-0.22%",
    "list": "-0.37%",
    "sets": "-0.04%",
    "symbols": "-0.01%",
    "values": "-0.16%",
    "total": "-0.08%"
  },
  "speed": {
    "primops": "-0.41%",
    "functionCalls": "-0.21%",
    "thunksMade": "-0.31%",
    "thunksAvoided": "-0.11%"
  }
}
```
Running `nix-diff` on firefox, only `libxcrypt` and `which` changed their hashes, and their diffs were trivial:
```jsonc
// before
"outputChecks":{"man":{},"out":{}}
// after
"outputChecks":{}
```
I also ran nix-diff on my own config, and the only diff was similar to this.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/557507
base-commit: 32ff6f4fcfe46b0c106e38681f18b147394f7376
