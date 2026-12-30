From: "lillycham" <lillycham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] setup-hooks/strip: Batch strip small files for efficiency with many non-object files
Date: Wed, 30 Dec 2026 13:15:50 +0000
Message-ID: <609421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609421
X-GitHub-Login: lillycham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `setup-hooks/strip` hook calls `xargs -n1 strip` once per file, with no file type check.

Calling `strip` once per file can cause significant startup overhead, especially on Darwin. This is particularly problematic on packages with many non-object files, such as those with a large `node_modules` tree.

I ran into this while building `deepseek-harness` on aarch64-darwin, which took around 18 minutes before on aarch64-darwin, and ~100-147 seconds on my local aarch64-linux VM:

| strip step | today | patched |
| --- | --- | --- |
| dsh, macOS | ~18.5 min (projected) | **12 s** |
| dsh, Linux VM | 100–147 s | **8–11 s**, 27 and 36 s in two noisier runs |
| 8 huge libraries + 500 headers, Linux | 0.53–0.57 s | 0.29–0.35 s |
| 1-file package, macOS / Linux | 61 / 6.3 ms | 63.5 / 7.0 ms |

This also likely applies to other packages such as gitlab, lemmy-ui and bazarr, though I couldn't get a fully representative sample from Hydra.

## Reproduction

The tests and reproductions I used to find and analyse this issue are here:

[https://github.com/lillycham/nixpkgs-strip-batching/](https://github.com/lillycham/nixpkgs-strip-batching/)

I used Claude Code for these; the important parts are NOTES.md (the results) and hooktests.nix.

## Change

Batch files up to 1MiB into groups of 100 per `strip` call, while processing large files individually to keep parallelism when stripping large binaries.

With `deepseek-harness` on Linux, this reduces time spent on `strip` from 100s to around 10s on 4 cores. Error handling and inode-based dedup are preserved.

## AI Disclosure

I used Claude Code to help me debug the root cause of this issue, and Claude wrote the tests and fix. I reviewed the patch and wrote this PR + commit message.

## Things done

I haven't done a full stdenv build locally due to memory constraints but I did build the first few packages of stdenv on aarch64-darwin and aarch64-linux with no issue.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609421
base-commit: 65af2a4bf46ed21929d5011e757f0adfe22f4d67
