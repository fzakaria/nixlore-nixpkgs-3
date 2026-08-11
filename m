From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] make-derivation: get rid of nested lists, cleanup derivation logic
Date: Tue, 11 Aug 2026 04:33:25 +0000
Message-ID: <551346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551346
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811043325.bvWINJ54XsRozEGhc2ZUgtrMCCzBfdLDrvtLvoenpTA@z>

We've had nested lists warning for a full cycle. We now start throwing on them, which makes it easier to do the next commit - moving our logic for typechecking dependencies and getting their outputs to the same step. This is a _very_ hot function -- accounting for 18% of the eval of `pkgs.firefox` -- so care is taken to do things as performantly as possible. Granted, I have a hunch that a lot of those numbers are just limitations of our function-based stack-profiler, but what can I say?

## Benchmarking

Stats diff for pkgs.firefox:
```json
{
  "attrset": {
    "lookups": "-0.16%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "-0.03%"
  },
  "memoryBytes": {
    "envs": "-4.25%",
    "list": null,
    "sets": null,
    "symbols": "+0.04%",
    "values": "-0.51%",
    "total": "-0.44%"
  },
  "speed": {
    "primops": "-1.99%",
    "functionCalls": "-6.75%",
    "thunksMade": "-1.14%",
    "thunksAvoided": "-2.05%"
  }
}
```
And real-time diff:
```
Benchmark 1: nix-instantiate --eval -A firefox.outPath
  Time (mean ± σ):      1.197 s ±  0.017 s    [User: 0.941 s, System: 0.220 s]
  Range (min … max):    1.172 s …  1.244 s    20 runs
Benchmark 2: nix-instantiate --eval -A firefox.outPath
  Time (mean ± σ):      1.184 s ±  0.009 s    [User: 0.935 s, System: 0.216 s]
  Range (min … max):    1.169 s …  1.206 s    20 runs
```
## Optimizations that didn't work out

1. Calling `map makeBuildBuild buildInputs'`, instead of passing the whole list to `makeBuildBuild` and mapping on it there. Would've saved a function call. For error message purposes, we need to know the index of the build input - so the dependency list needs to be passed fully to iterate again.
2. Avoiding splicing logic when we're not doing crosscomp. I tried defining `isCross = !lib.systems.equals hostPlatform targetPlatform`. However, this seemed to create an infrec on building firefox (now you see why I use it as my test case!). It also _probably_ wouldn't save any noticeable time, since the implementation of `or` for attrset lookups is fairly simple.
3. Defining `makeDependencies` inside the normal make-derivation logic rather than outside of it. We need to pass pname for error message purposes, but if we were in a context where `attrs` was accessible, this wouldn't be a problem. However, then we wouldn't be able to partially apply the attribute names, so we end up calling with an extra string regardless.
4. Inlining `getDev`. This would be difficult given point 2.

## An optimization we could try in the future

Some dependencies are always included by certain builders, and therefore get checked a bazillion times. Testing on my own config as an example (these numbers were similar for `pkgs.firefox`, I just wanted something larger):
```
   1151 trace: python-catch-conflicts-hook
   1185 trace: pypa-build-hook.sh
   1185 trace: python-runtime-deps-check-hook.sh
   1268 trace: pkg-config-wrapper
   1309 trace: pypa-install-hook
   1315 trace: python-output-dist-hook
   1327 trace: python-namespaces-hook.sh
   1336 trace: python-remove-bin-bytecode-hook
   1336 trace: python-remove-tests-dir-hook
   1340 trace: python-imports-check-hook.sh
   1342 trace: ensure-newer-sources-hook
   1351 trace: wrap-python-hook
   2505 trace: null
   3164 trace: python3
   6631 trace: curl
```
These are all the instances over 1000, and make up 27% of all the dependencies. curl is notably from fetchurl, and the rest are mostly from python. We could improve this by adding sepcial attributes like `__defaultBuildInputs` that would be read in setup.sh and concatenated to the normal lists. This would improve eval performance for mkDerivation wrappers, since they could pre-apply the `getDev` check for these. Something to think about, if this function is as critical as the eval profiler says it is.

Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551346
base-commit: 6409aa295eceb6217b34808e9731f735f83b5951
