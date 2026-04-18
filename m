From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sat, 18 Apr 2026 20:44:23 +0000
Message-ID: <511229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260418204423.rE2jrSvIyPfau_RA3j0_jtC5X9IhqHSHi5PQJYSHJ5I@z>

With this change, of all the `haskellPackages` that built for `x86_64-linux` on my days-old branching off `haskell-updates`, only `git-annex` still requires disabling `strictDeps`: https://github.com/NixOS/nixpkgs/pull/511230

My original motivation was peeling off an entire layer of cross-platform issues in one go instead of the usual "build HLS and another dozen dependency-heavy packages to kick the tires" but since I ended up with a somewhat decent workflow for this I'll be repeating the process for darwin with sandbox enabled. It works as follows:

I grabbed a snapshot from https://github.com/cdepillabout/nix-haskell-updates-status then fetched all the successful jobs
```bash
$ jq '.[2] | map(select((.buildstatus == 0) and (.job | contains("haskellPackages") and (contains("pkgsCross") | not) and (contains("pkgsMusl") | not) and (contains("pkgsStatic") | not))) .job)' ~/.cache/haskell-updates-build-report.json | wc -l
7395

$ jq '.[2] | map(select((.buildstatus == 0) and (.job | contains("haskellPackages") and (contains("pkgsCross") | not) and (contains("pkgsMusl") | not) and (contains("pkgsStatic") | not))) .job)' ~/.cache/haskell-updates-build-report.json | head -n 5
[
  "haskellPackages.AC-Angle.x86_64-linux",
  "haskellPackages.AC-Colour.x86_64-linux",
  "haskellPackages.AC-Boolean.x86_64-linux",
  "haskellPackages.AC-PPM.x86_64-linux",
...
```
so I could launch all their builds in one go with `strictDeps = true`. The vast majority of failures are from missing `hspec-discover` so I was able to do things like
```echo file-with-nix-build-output | grep -B 1 '> ghc-9.10.3: Haskell pre-processor: could not execute: hspec-discover' | grep -i suite```
to grap dozens in one go and drop them into `configuration-nix.nix` after some massaging with multiple cursors. Rinse and repeat until no builds transitively fail. This makes the amount of active human work roughly proportional to the depth of the dependency graph with only the latency proportional to number of packages (e.g. leave it building overnight).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511229
base-commit: a28fdd08538ceb5b85467138861879343906289c
