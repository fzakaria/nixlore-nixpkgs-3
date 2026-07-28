From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Tue, 28 Jul 2026 14:06:03 +0000
Message-ID: <546701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728140603.HNuohHPSMHzODGAELHr3VywO5qkLxzl11qw2pZB9RCc@z>

Testing on `shellcheck.outPath`. Hash remains the same.

## NIX_SHOW_STATS
```json
{
  "attrset": {
    "lookups": "-14.03%",
    "merges": "-7.79%",
    "mergeCopies": "-0.68%"
  },
  "list": {
    "concats": "-7.96%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-6.49%",
    "list": "-1.81%",
    "sets": "-1.65%",
    "symbols": "+0.05%",
    "values": "-3.11%",
    "total": "-2.43%"
  },
  "speed": {
    "primops": "-5.65%",
    "functionCalls": "-4.85%",
    "thunksMade": "-5.89%",
    "thunksAvoided": "-5.99%"
  }
}
```
## `hyperfine`
```sh
# before
Benchmark 1: result/bin/nix eval --expr '(import ./. {}).shellcheck.outPath' --impure
  Time (mean ± σ):      1.096 s ±  0.039 s    [User: 0.719 s, System: 0.195 s]
  Range (min … max):    1.042 s …  1.175 s    20 runs

# after
Benchmark 2: result/bin/nix eval --expr '(import ./. {}).shellcheck.outPath' --impure
  Time (mean ± σ):      1.024 s ±  0.019 s    [User: 0.681 s, System: 0.187 s]
  Range (min … max):    1.000 s …  1.067 s    20 runs
```
## `perf`
```vim
 Performance counter stats for 'result/bin/nix-instantiate --eval -A shellcheck.outPath --impure' (20 runs):

" before
                 0      context-switches:u               #      0.0 cs/sec  cs_per_second     
                 0      cpu-migrations:u                 #      0.0 migrations/sec  migrations_per_second
            58,813      page-faults:u                    #  76843.4 faults/sec  page_faults_per_second  ( +-  0.00% )
            765.36 msec task-clock:u                     #      1.0 CPUs  CPUs_utilized         ( +-  0.89% )
        15,341,990      branch-misses:u                  #      1.3 %  branch_miss_rate         ( +-  0.53% )  (50.07%)
     1,210,721,915      branches:u                       #   1581.9 M/sec  branch_frequency     ( +-  0.17% )  (50.04%)
     2,929,406,442      cpu-cycles:u                     #      3.8 GHz  cycles_frequency       ( +-  0.77% )  (66.70%)
     6,765,367,182      instructions:u                   #      2.3 instructions  insn_per_cycle  ( +-  0.16% )  (49.95%)
       455,732,323      stalled-cycles-frontend:u        #     0.16 frontend_cycles_idle        ( +-  0.67% )  (50.05%)

" after
                 0      context-switches:u               #      0.0 cs/sec  cs_per_second     
                 0      cpu-migrations:u                 #      0.0 migrations/sec  migrations_per_second
            57,771      page-faults:u                    #  78107.6 faults/sec  page_faults_per_second  ( +-  0.00% )
            739.63 msec task-clock:u                     #      1.0 CPUs  CPUs_utilized         ( +-  0.24% )
        14,735,749      branch-misses:u                  #      1.2 %  branch_miss_rate         ( +-  0.39% )  (49.73%)
     1,174,359,806      branches:u                       #   1587.8 M/sec  branch_frequency     ( +-  0.19% )  (50.11%)
     2,818,474,828      cpu-cycles:u                     #      3.8 GHz  cycles_frequency       ( +-  0.21% )  (66.90%)
     6,588,376,870      instructions:u                   #      2.3 instructions  insn_per_cycle  ( +-  0.20% )  (50.29%)
       432,067,468      stalled-cycles-frontend:u        #     0.15 frontend_cycles_idle        ( +-  0.33% )  (49.98%)
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546701
base-commit: e75803bf7c779f1dcb3805908fdf0690c8150836
