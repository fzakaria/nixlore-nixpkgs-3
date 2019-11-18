From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] essentia-extractor: init at 2.1_beta2
Date: Mon, 18 Nov 2019 00:29:09 +0000
Message-ID: <73589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73589
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Beets (`tools/audio/beets`) has a plugin called `absubmit` which relies on a statically linked binary provided by MusicBrainz. This is an example output of the `essentia` project called `streaming_extractor_music`, but called in the MusicBrainz archives as `essentia-extractor`. It reads an audio file and outputs a format the AcousticBrainz database can use.

Normally I'd try to package  `essentia` itself, but it uses waf as its build system and all my attempts to package it have left me depressed, so I think going with the binary provided by MusicBrainz, which they recommend, is a better approach. Citing the MB FAQ:

> Q: Why does AcousticBrainz prefer that people use the provided static extractor builds, rather than letting others build their own versions?

> A: Besides building your own version being a major pain, it is possible for different combinations of libraries and compilers (gcc vs clang, libffmpeg vs libav) to produce slightly different outputs. We're aiming to reduce the variances of output between the extractors in an effort to create the most consistent and stable dataset. We're going to build a test suite in the future that can evaluate the performance of a compiled extractor, but we're not quite there yet. So, for the time being, if it is possible in any way for you to use one of our static builds, we would greatly appreciate that. 

This will be followed by a PR fixing beets' deps.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73589
base-commit: 337714867a9e8d5eb9aff2f1cb335b7468965b50
